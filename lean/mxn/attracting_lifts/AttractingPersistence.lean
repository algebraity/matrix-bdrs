import AttractingRegularity

/-!
# Persistence of an attracting counterexample (Corollary 4.8)

If `θ₀` is an attracting counterexample with period `p`, there are an open set `U` of data
containing `θ₀` and continuous maps `Y₀, …, Y_{p-1}` on `U` into positive matrices such that for
every `θ ∈ U` the matrices `Y_i(θ)` are pairwise distinct and the actual BDRS matrices of `θ`
satisfy `X^{pj+i} → Y_i(θ)`. In particular BDRS fails to converge for every `θ ∈ U`. The set
`U` is open in the full data space: all of `M`, `r`, `c` and `v` are perturbed.

The proof chooses `k ≥ 1` with `‖D^k‖ < 1`, so that `T = Φ^{pk}` has a derivative of norm less
than one at the cycle. By continuity of the derivative in the data and the state, `T_θ` is a
contraction of a fixed closed ball for all data near `θ₀`. Its fixed point depends continuously
on `θ`, has period `p` for `Φ_θ`, and attracts the run, which enters the ball by continuity.
-/

namespace BDRS.Attracting
open BDRS.Cycle Filter Set Metric
open scoped BigOperators Topology NNReal
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-! ## Elementary lemmas -/

lemma tendsto_of_residues {X : Type*} [TopologicalSpace X] {f : ℕ → X} {L : X} {k : ℕ}
    (hk : 0 < k) (h : ∀ r < k, Tendsto (fun j => f (k * j + r)) atTop (𝓝 L)) :
    Tendsto f atTop (𝓝 L) := by
  rw [Filter.tendsto_atTop']
  intro s hs
  have hN : ∀ r < k, ∃ N, ∀ j ≥ N, f (k * j + r) ∈ s :=
    fun r hr => (Filter.tendsto_atTop'.1 (h r hr)) s hs
  choose! N hN using hN
  refine ⟨k * ∑ r ∈ Finset.range k, N r, fun n hn => ?_⟩
  have hr : n % k < k := Nat.mod_lt n hk
  have hle : N (n % k) ≤ ∑ r ∈ Finset.range k, N r :=
    Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_range.2 hr)
  have hq : ∑ r ∈ Finset.range k, N r ≤ n / k :=
    (Nat.le_div_iff_mul_le hk).2 (by rw [mul_comm]; exact hn)
  rw [← Nat.div_add_mod n k]
  exact hN _ hr _ (le_trans hle hq)

lemma exists_shift (m : ℕ) {p i : ℕ} (hp : 0 < p) (hi : i < p) :
    ∃ i' t : ℕ, i' < p ∧ m + i' = p * t + i := by
  obtain ⟨b, a, ha, hm⟩ : ∃ b a, a < p ∧ m = p * b + a :=
    ⟨m / p, m % p, Nat.mod_lt m hp, (Nat.div_add_mod m p).symm⟩
  subst hm
  by_cases hai : a ≤ i
  · refine ⟨i - a, b, by omega, ?_⟩
    generalize p * b = P
    omega
  · refine ⟨p + i - a, b + 1, by omega, ?_⟩
    rw [mul_add, mul_one]
    generalize p * b = P
    omega

lemma eq_of_mul_add {p t t' a b : ℕ} (ha : a < p) (hb : b < p) (h : p * t + a = p * t' + b) :
    a = b := by
  have h1 := congrArg (· % p) h
  rw [add_comm, Nat.add_mul_mod_self_left, add_comm, Nat.add_mul_mod_self_left,
    Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] at h1
  exact h1

lemma fixed_unique {T : LogState J → LogState J} {B : Set (LogState J)} {L : ℝ≥0} (hL1 : L < 1)
    (hL : LipschitzOnWith L T B) {y y' : LogState J} (hy : y ∈ B) (hy' : y' ∈ B)
    (h1 : T y = y) (h2 : T y' = y') : y = y' := by
  have hd := hL.dist_le_mul y hy y' hy'
  rw [h1, h2] at hd
  have hL1' : (L : ℝ) < 1 := by exact_mod_cast hL1
  have h0 : dist y y' = 0 := by
    by_contra hne
    have hpos := lt_of_le_of_ne dist_nonneg (Ne.symm hne)
    have : (L : ℝ) * dist y y' < dist y y' := by nlinarith
    linarith
  exact dist_eq_zero.1 h0

/-- Banach fixed point theorem on a closed ball. -/
lemma ball_fixed {T : LogState J → LogState J} {x : LogState J} {ρ : ℝ} {L : ℝ≥0} (hL1 : L < 1)
    (hρ : 0 ≤ ρ) (hmap : MapsTo T (closedBall x ρ) (closedBall x ρ))
    (hL : LipschitzOnWith L T (closedBall x ρ)) :
    ∃ y ∈ closedBall x ρ, T y = y ∧
      ∀ z ∈ closedBall x ρ, Tendsto (fun n => T^[n] z) atTop (𝓝 y) := by
  have hc : ContractingWith L (hmap.restrict T (closedBall x ρ) (closedBall x ρ)) :=
    ⟨hL1, LipschitzWith.of_dist_le_mul fun a b => hL.dist_le_mul a a.property b b.property⟩
  obtain ⟨y, hy, hyf, -, -⟩ := hc.exists_fixedPoint' isClosed_closedBall.isComplete hmap
    (mem_closedBall_self hρ) (edist_ne_top x (T x))
  refine ⟨y, hy, hyf, fun z hz => ?_⟩
  obtain ⟨y', hy', hyf', ht, -⟩ := hc.exists_fixedPoint' isClosed_closedBall.isComplete hmap
    hz (edist_ne_top z (T z))
  rwa [fixed_unique hL1 hL hy' hy hyf' hyf] at ht

lemma jointIter_comp_continuousAt (n : ℕ) {θ : Data I J} (hθ : θ ∈ posData)
    {f : Data I J → LogState J} (hf : ContinuousAt f θ) :
    ContinuousAt (fun θ' => jointIter n (θ', f θ')) θ :=
  ContinuousAt.comp (g := jointIter n) (f := fun θ' => (θ', f θ')) (x := θ)
    ((jointIter_continuousOn n).continuousAt (isOpen_S.mem_nhds (x := (θ, f θ)) ⟨hθ, trivial⟩))
    (continuousAt_id.prodMk hf)

lemma jointPhase_comp_continuousAt {θ : Data I J} (hθ : θ ∈ posData)
    {f : Data I J → LogState J} (hf : ContinuousAt f θ) :
    ContinuousAt (fun θ' => jointPhase (θ', f θ')) θ :=
  ContinuousAt.comp (g := jointPhase) (f := fun θ' => (θ', f θ')) (x := θ)
    ((jointPhase_continuousOn).continuousAt (isOpen_S.mem_nhds (x := (θ, f θ)) ⟨hθ, trivial⟩))
    (continuousAt_id.prodMk hf)

/-! ## Uniform contraction near the cycle -/

lemma uniform_contraction {N : ℕ} {θ₀ : Data I J} (hθ₀ : θ₀ ∈ posData) {s₀ : LogState J}
    (hfix : (dataMap θ₀)^[N] s₀ = s₀) (hnorm : ‖pderiv N θ₀ s₀‖ < 1) :
    ∃ L : ℝ≥0, L < 1 ∧ ∃ ρ > 0, ∃ V : Set (Data I J), IsOpen V ∧ θ₀ ∈ V ∧ V ⊆ posData ∧
      ∀ θ ∈ V, MapsTo (dataMap θ)^[N] (closedBall s₀ ρ) (closedBall s₀ ρ) ∧
        LipschitzOnWith L (dataMap θ)^[N] (closedBall s₀ ρ) := by
  set a := ‖pderiv N θ₀ s₀‖
  set l : ℝ := (1 + a) / 2 with hl
  have ha0 : 0 ≤ a := norm_nonneg _
  have hl1 : l < 1 := by rw [hl]; linarith
  have hla : a < l := by rw [hl]; linarith
  have hl0 : 0 ≤ l := by rw [hl]; linarith
  have hcont : ContinuousAt (fun z : Data I J × LogState J => pderiv N z.1 z.2) (θ₀, s₀) :=
    (pderiv_continuousOn N).continuousAt (isOpen_S.mem_nhds ⟨hθ₀, trivial⟩)
  have hev : ∀ᶠ z : Data I J × LogState J in 𝓝 (θ₀, s₀), ‖pderiv N z.1 z.2‖ < l :=
    hcont.norm.eventually_lt_const hla
  rw [nhds_prod_eq] at hev
  obtain ⟨pa, hpa, pb, hpb, hp⟩ := Filter.eventually_prod_iff.1 hev
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.1 hpb
  set ρ := ε / 2 with hρ
  have hρ0 : 0 < ρ := by rw [hρ]; positivity
  have hT0 : ContinuousAt (fun θ : Data I J => jointIter N (θ, s₀)) θ₀ :=
    jointIter_comp_continuousAt N hθ₀ continuousAt_const
  have hdisp : ∀ᶠ θ in 𝓝 θ₀, dist ((dataMap θ)^[N] s₀) s₀ < (1 - l) * ρ := by
    have ht := hT0.tendsto
    have he : jointIter N (θ₀, s₀) = s₀ := hfix
    rw [he] at ht
    exact (Metric.tendsto_nhds.1 ht) _ (by nlinarith)
  have hmem : {θ | pa θ ∧ dist ((dataMap θ)^[N] s₀) s₀ < (1 - l) * ρ ∧ θ ∈ posData} ∈ 𝓝 θ₀ :=
    hpa.and (hdisp.and (isOpen_posData.mem_nhds hθ₀))
  obtain ⟨V, hVsub, hVopen, hθV⟩ := _root_.mem_nhds_iff.1 hmem
  refine ⟨⟨l, hl0⟩, by exact_mod_cast hl1, ρ, hρ0, V, hVopen, hθV, fun θ hθ => (hVsub hθ).2.2, ?_⟩
  intro θ hθ
  obtain ⟨hpaθ, hdθ, hposθ⟩ := hVsub hθ
  have hbound : ∀ x ∈ closedBall s₀ ρ, ‖pderiv N θ x‖ < l := by
    intro x hx
    have hx' : dist x s₀ < ε := by
      have := mem_closedBall.1 hx; rw [hρ] at this; linarith
    exact hp hpaθ (hball hx')
  have hLip : LipschitzOnWith ⟨l, hl0⟩ (dataMap θ)^[N] (closedBall s₀ ρ) := by
    apply (convex_closedBall s₀ ρ).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
      (f' := fun x => pderiv N θ x)
    · intro x _; exact (iterate_hasFDerivAt N hposθ x).hasFDerivWithinAt
    · intro x hx
      exact NNReal.coe_le_coe.1 (by rw [coe_nnnorm]; exact (hbound x hx).le)
  refine ⟨?_, hLip⟩
  intro x hx
  have h1 : dist ((dataMap θ)^[N] x) ((dataMap θ)^[N] s₀) ≤ l * dist x s₀ :=
    hLip.dist_le_mul x hx s₀ (mem_closedBall_self hρ0.le)
  have h2 := dist_triangle ((dataMap θ)^[N] x) ((dataMap θ)^[N] s₀) s₀
  have hx' := mem_closedBall.1 hx
  rw [mem_closedBall]
  nlinarith

/-! ## The persistence theorem -/

/-- **Corollary 4.8, at the cycle.** An attracting cycle of positive data persists on an open
set of data, with continuously varying limit phases. The limits at `θ₀` are the cycle phases,
listed through a bijection `τ` of the indices, and every inequality between two limits at `θ₀`
persists on the open set. -/
theorem attracting_persistence_cycle {p : ℕ} {q : ℝ} {θ₀ : Data I J} (hθ₀ : θ₀ ∈ posData)
    (hp2 : 2 ≤ p) (hq0 : 0 < q) (hq1 : q < 1) {s₀ : LogState J}
    (hcyc : IsAttractingCycle p q θ₀.1 θ₀.2.1 θ₀.2.2.1 θ₀.2.2.2 s₀) :
    ∃ U : Set (Data I J), IsOpen U ∧ θ₀ ∈ U ∧ U ⊆ posData ∧
      ∃ Y : Fin p → Data I J → I → J → ℝ, (∀ i, ContinuousOn (Y i) U) ∧
        (∃ τ : Fin p → Fin p, Function.Bijective τ ∧ ∀ i, Y i θ₀ =
          phase θ₀.1 θ₀.2.1 θ₀.2.2.1 ((stateMap θ₀.1 θ₀.2.1 θ₀.2.2.1)^[(τ i : ℕ)] s₀)) ∧
        ∀ θ ∈ U, (∀ i a b, 0 < Y i θ a b) ∧ (∀ a b, Y a θ₀ ≠ Y b θ₀ → Y a θ ≠ Y b θ) ∧
          (∃ a b, Y a θ ≠ Y b θ) ∧
          (∀ i : Fin p, Tendsto (fun j : ℕ => ((bdrsStep θ.2.1 θ.2.2.1)^[p * j + i] (θ.1, θ.2.2.2)).1)
            atTop (𝓝 (Y i θ))) ∧
          ¬ ∃ X : I → J → ℝ,
            Tendsto (fun n => ((bdrsStep θ.2.1 θ.2.2.1)^[n] (θ.1, θ.2.2.2)).1) atTop (𝓝 X) := by
  have hp : 0 < p := by omega
  obtain ⟨D, hD, C, hC⟩ := hcyc.rate
  -- A power of the derivative has norm less than one.
  have hev : ∀ᶠ k in atTop, C * q ^ k < 1 := by
    have ht : Tendsto (fun k => C * q ^ k) atTop (𝓝 (C * 0)) :=
      (tendsto_pow_atTop_nhds_zero_of_lt_one hq0.le hq1).const_mul C
    rw [mul_zero] at ht
    exact ht.eventually_lt_const zero_lt_one
  obtain ⟨k, hkC, hk1⟩ := (hev.and (eventually_ge_atTop 1)).exists
  have hk : 0 < k := by omega
  set N := p * k with hN
  have hper0 : (dataMap θ₀)^[p] s₀ = s₀ := hcyc.periodic
  have hfixN : (dataMap θ₀)^[N] s₀ = s₀ := by
    rw [hN, Function.iterate_mul]; exact Function.iterate_fixed hper0 k
  have hDk : HasFDerivAt (dataMap θ₀)^[N] (D ^ k) s₀ := by
    rw [hN, Function.iterate_mul]; exact hD.iterate hper0 k
  have hpd : pderiv N θ₀ s₀ = D ^ k := (iterate_hasFDerivAt N hθ₀ s₀).unique hDk
  have hnorm : ‖pderiv N θ₀ s₀‖ < 1 := by rw [hpd]; exact lt_of_le_of_lt (hC k) hkC
  obtain ⟨L, hL1, ρ, hρ, V, hVopen, hθV, hVpos, hV⟩ := uniform_contraction hθ₀ hfixN hnorm
  -- The fixed points.
  have hfp : ∀ θ ∈ V, ∃ y ∈ closedBall s₀ ρ, (dataMap θ)^[N] y = y ∧
      ∀ z ∈ closedBall s₀ ρ, Tendsto (fun n => ((dataMap θ)^[N])^[n] z) atTop (𝓝 y) :=
    fun θ hθ => ball_fixed hL1 hρ.le (hV θ hθ).1 (hV θ hθ).2
  choose! sf hsfB hsfix hsft using hfp
  have hsf0 : sf θ₀ = s₀ := fixed_unique hL1 (hV θ₀ hθV).2 (hsfB θ₀ hθV)
    (mem_closedBall_self hρ.le) (hsfix θ₀ hθV) hfixN
  -- Continuity of the fixed point.
  have hsf_cont : ∀ θ' ∈ V, ContinuousAt sf θ' := by
    intro θ' hθ'
    have hg : ContinuousAt (fun θ : Data I J => jointIter N (θ, sf θ')) θ' :=
      jointIter_comp_continuousAt N (hVpos hθ') continuousAt_const
    have hg' : Tendsto (fun θ => dist ((dataMap θ)^[N] (sf θ')) (sf θ')) (𝓝 θ') (𝓝 0) := by
      have ht := hg.tendsto
      have he : jointIter N (θ', sf θ') = sf θ' := hsfix θ' hθ'
      rw [he] at ht
      exact tendsto_iff_dist_tendsto_zero.1 ht
    have hL1' : (L : ℝ) < 1 := by exact_mod_cast hL1
    rw [ContinuousAt, tendsto_iff_dist_tendsto_zero]
    have hlim : Tendsto (fun θ => dist ((dataMap θ)^[N] (sf θ')) (sf θ') / (1 - L)) (𝓝 θ') (𝓝 0) := by
      simpa using hg'.div_const (1 - (L : ℝ))
    apply squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) _ hlim
    filter_upwards [hVopen.mem_nhds hθ'] with θ hθ
    have h1 := (hV θ hθ).2.dist_le_mul (sf θ) (hsfB θ hθ) (sf θ') (hsfB θ' hθ')
    rw [hsfix θ hθ] at h1
    have tri := dist_triangle (sf θ) ((dataMap θ)^[N] (sf θ')) (sf θ')
    rw [le_div_iff₀ (by linarith)]
    have e : dist (sf θ) (sf θ') * (1 - L) = dist (sf θ) (sf θ') - L * dist (sf θ) (sf θ') := by ring
    rw [e]
    linarith
  -- Period `p` of the fixed point, near `θ₀`.
  have hper_ev : ∀ᶠ θ in 𝓝 θ₀, (dataMap θ)^[p] (sf θ) = sf θ := by
    have hφ : ContinuousAt (fun θ : Data I J => jointIter p (θ, sf θ)) θ₀ :=
      jointIter_comp_continuousAt p hθ₀ (hsf_cont θ₀ hθV)
    have hval : jointIter p (θ₀, sf θ₀) = s₀ := by
      show (dataMap θ₀)^[p] (sf θ₀) = s₀; rw [hsf0, hper0]
    have hin : ∀ᶠ θ in 𝓝 θ₀, jointIter p (θ, sf θ) ∈ ball s₀ ρ := by
      have ht := hφ.tendsto; rw [hval] at ht
      exact ht (isOpen_ball.mem_nhds (mem_ball_self hρ))
    filter_upwards [hin, hVopen.mem_nhds hθV] with θ hθin hθ
    have hfixed : (dataMap θ)^[N] ((dataMap θ)^[p] (sf θ)) = (dataMap θ)^[p] (sf θ) := by
      rw [← Function.iterate_add_apply, add_comm, Function.iterate_add_apply, hsfix θ hθ]
    exact fixed_unique hL1 (hV θ hθ).2 (ball_subset_closedBall hθin) (hsfB θ hθ) hfixed
      (hsfix θ hθ)
  -- The run enters the ball.
  obtain ⟨k₀, hk₀⟩ := hcyc.run_tendsto
  obtain ⟨j₀, hj₀⟩ := ((Metric.tendsto_nhds.1 hk₀) ρ hρ).exists
  set k₁ := k₀ + p * j₀ with hk₁
  have hrun_ev : ∀ᶠ θ in 𝓝 θ₀, runState θ.1 θ.2.1 θ.2.2.1 θ.2.2.2 k₁ ∈ ball s₀ ρ :=
    ((runState_continuousOn k₁).continuousAt (isOpen_posData.mem_nhds hθ₀)).tendsto
      (isOpen_ball.mem_nhds hj₀)
  -- Index shifts and the limit phases.
  have hsh : ∀ i : Fin p, ∃ i' t : ℕ, i' < p ∧ (k₁ + 1) + i' = p * t + i :=
    fun i => exists_shift (k₁ + 1) hp i.2
  choose ish tsh hish htsh using hsh
  let Y : Fin p → Data I J → I → J → ℝ := fun i θ =>
    phase θ.1 θ.2.1 θ.2.2.1 ((dataMap θ)^[ish i] (sf θ))
  have hY_cont : ∀ i, ∀ θ ∈ V, ContinuousAt (Y i) θ := by
    intro i θ hθ
    have h1 : ContinuousAt (fun θ' : Data I J => jointIter (ish i) (θ', sf θ')) θ :=
      jointIter_comp_continuousAt (ish i) (hVpos hθ) (hsf_cont θ hθ)
    exact jointPhase_comp_continuousAt (hVpos hθ) h1
  -- The index bijection and the limits at `θ₀`.
  let τ : Fin p → Fin p := fun i => ⟨ish i, hish i⟩
  have hτinj : Function.Injective τ := by
    intro a b hab
    have hab' : ish a = ish b := congrArg Fin.val hab
    have ha := htsh a
    have hb := htsh b
    rw [hab'] at ha
    exact Fin.ext (eq_of_mul_add a.2 b.2 (ha.symm.trans hb))
  have hτ : Function.Bijective τ := ⟨hτinj, Finite.injective_iff_surjective.1 hτinj⟩
  have hY0 : ∀ i, Y i θ₀ = phase θ₀.1 θ₀.2.1 θ₀.2.2.1
      ((stateMap θ₀.1 θ₀.2.1 θ₀.2.2.1)^[(τ i : ℕ)] s₀) := by
    intro i; simp only [Y, hsf0]; rfl
  have hne0 : ∃ a b, Y a θ₀ ≠ Y b θ₀ := by
    obtain ⟨a, b, hab⟩ := hcyc.phases_ne
    obtain ⟨a', rfl⟩ := hτ.2 a
    obtain ⟨b', rfl⟩ := hτ.2 b
    exact ⟨a', b', by rw [hY0, hY0]; exact hab⟩
  have hdist_ev : ∀ᶠ θ in 𝓝 θ₀, ∀ a b : Fin p, Y a θ₀ ≠ Y b θ₀ → Y a θ ≠ Y b θ := by
    rw [eventually_all]; intro a
    rw [eventually_all]; intro b
    by_cases hab : Y a θ₀ = Y b θ₀
    · exact Eventually.of_forall fun _ h => absurd hab h
    · have hpair : ContinuousAt (fun θ => (Y a θ, Y b θ)) θ₀ :=
        (hY_cont a θ₀ hθV).prodMk (hY_cont b θ₀ hθV)
      have hopen : IsOpen {u : (I → J → ℝ) × (I → J → ℝ) | u.1 ≠ u.2} :=
        isClosed_diagonal.isOpen_compl
      exact (hpair.eventually (hopen.mem_nhds hab)).mono fun _ h _ => h
  -- The open set.
  obtain ⟨U, hUsub, hUopen, hθU⟩ := _root_.mem_nhds_iff.1
    (((hper_ev.and hrun_ev).and hdist_ev).and (hVopen.mem_nhds hθV))
  refine ⟨U, hUopen, hθU, fun θ hθ => hVpos (hUsub hθ).2, Y,
    fun i => fun θ hθ => (hY_cont i θ (hUsub hθ).2).continuousWithinAt, ⟨τ, hτ, hY0⟩, ?_⟩
  intro θ hθ
  obtain ⟨⟨⟨hperθ, hrunθ⟩, hdistθ⟩, hθV'⟩ := hUsub hθ
  have hpos := hVpos hθV'
  have hMθ := hpos.1
  have hrθ := hpos.2.1
  have hcθ := hpos.2.2.1
  have hvθ := hpos.2.2.2
  have hneθ : ∃ a b, Y a θ ≠ Y b θ := by
    obtain ⟨a, b, hab⟩ := hne0
    exact ⟨a, b, hdistθ a b hab⟩
  -- Convergence of the run along multiples of `p`.
  have hrunN : Tendsto (fun j => runState θ.1 θ.2.1 θ.2.2.1 θ.2.2.2 (k₁ + N * j)) atTop (𝓝 (sf θ)) := by
    have ht := hsft θ hθV' _ (ball_subset_closedBall hrunθ)
    refine ht.congr fun j => ?_
    rw [runState_iterate hMθ hrθ hcθ hvθ k₁ (N * j), Function.iterate_mul (stateMap θ.1 θ.2.1 θ.2.2.1) N j]
    rfl
  have hrunp : Tendsto (fun m => runState θ.1 θ.2.1 θ.2.2.1 θ.2.2.2 (k₁ + p * m)) atTop (𝓝 (sf θ)) := by
    apply tendsto_of_residues hk
    intro r _
    have hcont := (iterate_continuous hpos (p * r)).tendsto (sf θ)
    have hfix : (dataMap θ)^[p * r] (sf θ) = sf θ := by
      rw [Function.iterate_mul]; exact Function.iterate_fixed hperθ r
    rw [hfix] at hcont
    refine (hcont.comp hrunN).congr fun j => ?_
    have e : k₁ + p * (k * j + r) = (k₁ + N * j) + p * r := by rw [hN]; ring
    show (dataMap θ)^[p * r] (runState θ.1 θ.2.1 θ.2.2.1 θ.2.2.2 (k₁ + N * j)) = _
    rw [e, runState_iterate hMθ hrθ hcθ hvθ (k₁ + N * j) (p * r)]
    rfl
  have hX : ∀ i : Fin p, Tendsto (fun j : ℕ => ((bdrsStep θ.2.1 θ.2.2.1)^[p * j + i] (θ.1, θ.2.2.2)).1)
      atTop (𝓝 (Y i θ)) := by
    intro i
    have hs : Tendsto (fun m => runState θ.1 θ.2.1 θ.2.2.1 θ.2.2.2 (k₁ + p * m + ish i)) atTop
        (𝓝 ((dataMap θ)^[ish i] (sf θ))) := by
      refine (((iterate_continuous hpos (ish i)).tendsto (sf θ)).comp hrunp).congr fun m => ?_
      show (dataMap θ)^[ish i] (runState θ.1 θ.2.1 θ.2.2.1 θ.2.2.2 (k₁ + p * m)) = _
      rw [runState_iterate hMθ hrθ hcθ hvθ (k₁ + p * m) (ish i)]
      rfl
    have hph : Continuous (fun s : LogState J => phase θ.1 θ.2.1 θ.2.2.1 s) := by
      have := (jointPhase_continuousOn (I := I) (J := J)).comp_continuous
        (continuous_const.prodMk continuous_id) (fun s => (⟨hpos, trivial⟩ : (θ, s) ∈ domS))
      exact this
    have hg : Tendsto (fun m => ((bdrsStep θ.2.1 θ.2.2.1)^[k₁ + p * m + ish i + 1]
        (θ.1, θ.2.2.2)).1) atTop (𝓝 (Y i θ)) := by
      refine ((hph.tendsto _).comp hs).congr fun m => ?_
      show phase θ.1 θ.2.1 θ.2.2.1 (runState θ.1 θ.2.1 θ.2.2.1 θ.2.2.2 (k₁ + p * m + ish i)) = _
      rw [matrix_eq_phase hMθ hrθ hcθ hvθ]
    refine (hg.comp (tendsto_sub_atTop_nat (tsh i))).congr' ?_
    filter_upwards [eventually_ge_atTop (tsh i)] with j hj
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hj
    simp only [Function.comp, Nat.add_sub_cancel_left]
    congr 2
    have e := htsh i
    rw [mul_add]
    linarith
  refine ⟨fun i a b => phase_pos hpos _ a b, fun a b hab => hdistθ a b hab, hneθ, hX, ?_⟩
  rintro ⟨X, hXlim⟩
  have hsub : ∀ i : Fin p, Tendsto (fun j : ℕ => ((bdrsStep θ.2.1 θ.2.2.1)^[p * j + i]
      (θ.1, θ.2.2.2)).1) atTop (𝓝 X) := by
    intro i
    refine hXlim.comp (tendsto_atTop_mono (fun j => ?_) tendsto_id)
    simp only [id]
    nlinarith [i.2]
  obtain ⟨a, b, hab⟩ := hneθ
  exact hab ((tendsto_nhds_unique (hX a) (hsub a)).trans (tendsto_nhds_unique (hX b) (hsub b)).symm)

/-- **Corollary 4.8.** An attracting counterexample persists on an open set of data, with
continuously varying limit phases that are not all equal; the BDRS matrices do not converge. -/
theorem attracting_persistence {p : ℕ} {q : ℝ} {θ₀ : Data I J}
    (h : IsAttractingCounterexample p q θ₀.1 θ₀.2.1 θ₀.2.2.1 θ₀.2.2.2) :
    ∃ U : Set (Data I J), IsOpen U ∧ θ₀ ∈ U ∧ U ⊆ posData ∧
      ∃ Y : Fin p → Data I J → I → J → ℝ, (∀ i, ContinuousOn (Y i) U) ∧
        ∀ θ ∈ U, (∀ i a b, 0 < Y i θ a b) ∧ (∃ a b, Y a θ ≠ Y b θ) ∧
          (∀ i : Fin p, Tendsto (fun j : ℕ => ((bdrsStep θ.2.1 θ.2.2.1)^[p * j + i] (θ.1, θ.2.2.2)).1)
            atTop (𝓝 (Y i θ))) ∧
          ¬ ∃ X : I → J → ℝ,
            Tendsto (fun n => ((bdrsStep θ.2.1 θ.2.2.1)^[n] (θ.1, θ.2.2.2)).1) atTop (𝓝 X) := by
  obtain ⟨hM, hr, hc, hv, -, -, hp2, hq0, hq1, s₀, hcyc⟩ := h
  obtain ⟨U, hU, hθU, hUpos, Y, hY, -, hall⟩ :=
    attracting_persistence_cycle ⟨hM, hr, hc, hv⟩ hp2 hq0 hq1 hcyc
  exact ⟨U, hU, hθU, hUpos, Y, hY, fun θ hθ =>
    ⟨(hall θ hθ).1, (hall θ hθ).2.2.1, (hall θ hθ).2.2.2⟩⟩

/-- **Corollary 4.8** with pairwise distinct phases: the `p` limit phases stay pairwise distinct
on the open set. -/
theorem attracting_persistence_distinct {p : ℕ} {q : ℝ} {θ₀ : Data I J}
    (h : IsDistinctAttractingCounterexample p q θ₀.1 θ₀.2.1 θ₀.2.2.1 θ₀.2.2.2) :
    ∃ U : Set (Data I J), IsOpen U ∧ θ₀ ∈ U ∧ U ⊆ posData ∧
      ∃ Y : Fin p → Data I J → I → J → ℝ, (∀ i, ContinuousOn (Y i) U) ∧
        ∀ θ ∈ U, (∀ i a b, 0 < Y i θ a b) ∧ Function.Injective (fun i => Y i θ) ∧
          (∀ i : Fin p, Tendsto (fun j : ℕ => ((bdrsStep θ.2.1 θ.2.2.1)^[p * j + i] (θ.1, θ.2.2.2)).1)
            atTop (𝓝 (Y i θ))) ∧
          ¬ ∃ X : I → J → ℝ,
            Tendsto (fun n => ((bdrsStep θ.2.1 θ.2.2.1)^[n] (θ.1, θ.2.2.2)).1) atTop (𝓝 X) := by
  obtain ⟨hM, hr, hc, hv, -, -, hp2, hq0, hq1, s₀, hcyc, hinj⟩ := h
  obtain ⟨U, hU, hθU, hUpos, Y, hY, ⟨τ, hτ, hY0⟩, hall⟩ :=
    attracting_persistence_cycle ⟨hM, hr, hc, hv⟩ hp2 hq0 hq1 hcyc
  have hinj0 : Function.Injective (fun i => Y i θ₀) := by
    intro a b hab
    simp only [hY0] at hab
    exact hτ.1 (hinj hab)
  refine ⟨U, hU, hθU, hUpos, Y, hY, fun θ hθ => ⟨(hall θ hθ).1, ?_, (hall θ hθ).2.2.2⟩⟩
  intro a b hab
  by_contra hne
  exact (hall θ hθ).2.1 a b (fun h0 => hne (hinj0 h0)) hab

/-- **Corollary 4.8**, stated on the data set `𝒟_{m,n}` with its subspace topology: the set
`U ∩ 𝒟_{m,n}` is open in `𝒟_{m,n}` and contains `θ₀`. -/
theorem attracting_persistence_prob {p : ℕ} {q : ℝ} {θ₀ : Data I J}
    (h : IsAttractingCounterexample p q θ₀.1 θ₀.2.1 θ₀.2.2.1 θ₀.2.2.2) :
    ∃ U : Set (Data I J), IsOpen U ∧ θ₀ ∈ U ∩ probData ∧
      ∃ Y : Fin p → Data I J → I → J → ℝ, (∀ i, ContinuousOn (Y i) (U ∩ probData)) ∧
        ∀ θ ∈ U ∩ probData, (∀ i a b, 0 < Y i θ a b) ∧ (∃ a b, Y a θ ≠ Y b θ) ∧
          (∀ i : Fin p, Tendsto (fun j : ℕ => ((bdrsStep θ.2.1 θ.2.2.1)^[p * j + i] (θ.1, θ.2.2.2)).1)
            atTop (𝓝 (Y i θ))) ∧
          ¬ ∃ X : I → J → ℝ,
            Tendsto (fun n => ((bdrsStep θ.2.1 θ.2.2.1)^[n] (θ.1, θ.2.2.2)).1) atTop (𝓝 X) := by
  have hprob : θ₀ ∈ probData :=
    ⟨⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩, h.2.2.2.2.1, h.2.2.2.2.2.1⟩
  obtain ⟨U, hU, hθU, -, Y, hY, hall⟩ := attracting_persistence h
  exact ⟨U, hU, ⟨hθU, hprob⟩, Y, fun i => (hY i).mono inter_subset_left,
    fun θ hθ => hall θ hθ.1⟩

/-- **Corollary 4.8** on `𝒟_{m,n}`, with pairwise distinct phases. -/
theorem attracting_persistence_distinct_prob {p : ℕ} {q : ℝ} {θ₀ : Data I J}
    (h : IsDistinctAttractingCounterexample p q θ₀.1 θ₀.2.1 θ₀.2.2.1 θ₀.2.2.2) :
    ∃ U : Set (Data I J), IsOpen U ∧ θ₀ ∈ U ∩ probData ∧
      ∃ Y : Fin p → Data I J → I → J → ℝ, (∀ i, ContinuousOn (Y i) (U ∩ probData)) ∧
        ∀ θ ∈ U ∩ probData, (∀ i a b, 0 < Y i θ a b) ∧ Function.Injective (fun i => Y i θ) ∧
          (∀ i : Fin p, Tendsto (fun j : ℕ => ((bdrsStep θ.2.1 θ.2.2.1)^[p * j + i] (θ.1, θ.2.2.2)).1)
            atTop (𝓝 (Y i θ))) ∧
          ¬ ∃ X : I → J → ℝ,
            Tendsto (fun n => ((bdrsStep θ.2.1 θ.2.2.1)^[n] (θ.1, θ.2.2.2)).1) atTop (𝓝 X) := by
  have hprob : θ₀ ∈ probData :=
    ⟨⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩, h.2.2.2.2.1, h.2.2.2.2.2.1⟩
  obtain ⟨U, hU, hθU, -, Y, hY, hall⟩ := attracting_persistence_distinct h
  exact ⟨U, hU, ⟨hθU, hprob⟩, Y, fun i => (hY i).mono inter_subset_left,
    fun θ hθ => hall θ hθ.1⟩

#print axioms attracting_persistence_cycle
#print axioms attracting_persistence
#print axioms attracting_persistence_distinct
#print axioms attracting_persistence_prob
#print axioms attracting_persistence_distinct_prob

end
end BDRS.Attracting
