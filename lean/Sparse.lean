import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace Sparse

theorem removal (d i R e : ℝ) (hi : 0 ≤ i) :
    2*(d-i-1+R*e) ≤ 2*d-1-i+2*R*e := by linarith only [hi]

theorem groupCost (d i : ℝ) : (d-1)+(d-i)+i=2*d-1 := by ring

theorem halfMargin (d k t E : ℝ)
    (h : 2*E ≤ (2*d-1)*k*t) : E ≤ (d-1/2)*k*t := by
  linarith only [h]

theorem linkSplit (w j t p : ℝ) :
    (w-(j+1))*t+(j-1)*t-p*t=(w-2-p)*t := by ring

theorem dimensionSaving (w p j z x : ℝ)
    (h : (w-p)*z ≤ j*x) : (w-2-p)*z ≤ j*x-2*z := by
  linarith only [h]

theorem scoreStep (D j d p e S B : ℝ) :
    ((D-j)/2+d*(p+e))*(S-B)-(D/2+d*e)*S =
      (d*p-j/2)*S-((D-j)/2+d*(p+e))*B := by ring

theorem corner (w U j a S : ℝ) (h : j*a*S=w*U) :
    -(j*w/2)*U+j*a*S/2 = -((j-1)*w*U/2) := by
  linarith only [h]

theorem leftSmall (C D E x f g h : ℝ)
    (h1 : f ≤ g) (h2 : C-E*x+g ≤ h) :
    (D-E)*x ≤ -C + D*x + h - f := by linarith only [h1,h2]

theorem leftLarge (C D U f g h : ℝ) (h1 : f ≤ g) (h2 : g-h ≤ C) :
    D*U-2*C ≤ -C+D*U+h-f := by linarith only [h1,h2]

theorem rightSmall (C D E x v f g h : ℝ)
    (h1 : f+v ≤ h) (h2 : C-E*x+g ≤ f) :
    (D-E)*x ≤ -C+D*x+h-v-g := by linarith only [h1,h2]

theorem rightLargeFirst (C D U x v g f b : ℝ)
    (h1 : g ≤ C+f) (h2 : v-b+f ≤ D*x) :
    D*U-2*C ≤ -C+D*(x+U)+b-v-g := by linarith only [h1,h2]

theorem rightLargeSecond (C D U x v y g f b : ℝ)
    (h1 : g ≤ C+f) (h2 : f-b+v ≤ D*y) :
    D*U-2*C ≤ -C+D*(x+U)+D*(y-x)+b-v-g := by
  linarith only [h1,h2]

theorem blockMargin (D E U C : ℝ) (hc : 2*C=E*U) :
    D*U-2*C=(D-E)*U := by linarith only [hc]

theorem mergedStars (p j : ℝ) : (j+1)*p-(p-1)*j=p+j := by ring

theorem shiftedCorner (p j : ℝ) : (j+1)*p-j-(p-2)*j=p+j := by ring

theorem initialLetters (r j p b : ℝ) (h : r=j+b) :
    r-(b-p+1)+1=j+p := by linarith only [h]

theorem crossings (i h r : ℝ) :
    (h-i)+(r-h+1)=r-i+1 := by ring

theorem groupGain (p j : ℝ) :
    (j+1)*p-(p-1)*(j-1)=j+p+(p-1) := by ring

theorem groundShift (n i r j : ℝ) :
    (n-i)-(r-i+1)+j=(n-(r-j)+1)-2 := by ring

theorem holes (D u E H G M a : ℝ) (h : H-G+M ≤ (D-a)*u) :
    E+H+M+a*u ≤ E+D*u+G := by linarith only [h]

theorem surplusWords (D z E H G M a u : ℝ)
    (h : M-G+H ≤ (D-a)*z) :
    E-D*z+H+M+a*u ≤ E+a*(u-z)+G := by linarith only [h]

theorem complement (D V s t a b g : ℝ) :
    (a+D*(2*(s+t)-V)/2)-(b+D*(2*s-V)/2)-g=D*t-b+a-g := by ring

theorem saturated (D k t m f g : ℝ)
    (h : m-f+g ≤ (D-k)*t) :
    k*t ≤ D*t-m+f-g := by linarith only [h]

end Sparse

#print axioms Sparse.removal
#print axioms Sparse.groupCost
#print axioms Sparse.halfMargin
#print axioms Sparse.linkSplit
#print axioms Sparse.dimensionSaving
#print axioms Sparse.scoreStep
#print axioms Sparse.corner
#print axioms Sparse.leftSmall
#print axioms Sparse.leftLarge
#print axioms Sparse.rightSmall
#print axioms Sparse.rightLargeFirst
#print axioms Sparse.rightLargeSecond
#print axioms Sparse.blockMargin
#print axioms Sparse.mergedStars
#print axioms Sparse.shiftedCorner
#print axioms Sparse.initialLetters
#print axioms Sparse.crossings
#print axioms Sparse.groupGain
#print axioms Sparse.groundShift
#print axioms Sparse.holes
#print axioms Sparse.surplusWords
#print axioms Sparse.complement
#print axioms Sparse.saturated
