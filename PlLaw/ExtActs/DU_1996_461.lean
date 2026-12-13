import PlLaw.Ext

/-! DU/1996/461: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_461
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1973/225" => .uchylony
  | "DU/1975/105" => .uchylony
  | "DU/1975/232" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1982/267" => .uchylony
  | "DU/1983/135" => .uchylony
  | "DU/1983/144" => .uchylony
  | "DU/1983/145" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1986/1" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1989/156" => .uchylony
  | "DU/1989/190" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/250" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/390" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/58" => .uchylony
  | "DU/1991/201" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/450" => .uchylony
  | "DU/1991/472" => .uchylony
  | "DU/1991/474" => .obowiazujacy
  | "DU/1992/321" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1993/583" => .uchylony
  | "DU/1993/602" => .obowiazujacy
  | "DU/1994/339" => .uchylony
  | "DU/1994/385" => .obowiazujacy
  | "DU/1994/516" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/333" => .uchylony
  | "DU/1995/473" => .obowiazujacy
  | "DU/1995/577" => .uchylony
  | "DU/1995/617" => .uchylony
  | "DU/1995/681" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1984/268"⟩, ⟨0, "DU/1989/190"⟩, ⟨0, "DU/1990/206"⟩, ⟨0, "DU/1990/390"⟩, ⟨0, "DU/1991/24"⟩, ⟨0, "DU/1991/350"⟩, ⟨0, "DU/1992/84"⟩, ⟨17, "DU/1989/190"⟩, ⟨17, "DU/1990/206"⟩, ⟨23, "DU/1989/192"⟩, ⟨23, "DU/1990/206"⟩, ⟨23, "DU/1996/110"⟩, ⟨31, "DU/1989/190"⟩, ⟨31, "DU/1990/206"⟩, ⟨34, "DU/1990/206"⟩, ⟨34, "DU/1991/474"⟩, ⟨42, "DU/1990/206"⟩, ⟨45, "DU/1991/350"⟩, ⟨45, "DU/1992/85"⟩, ⟨45, "DU/1993/127"⟩, ⟨45, "DU/1995/25"⟩, ⟨52, "DU/1992/84"⟩, ⟨52, "DU/1993/602"⟩, ⟨52, "DU/1994/385"⟩, ⟨52, "DU/1995/473"⟩, ⟨52, "DU/1995/681"⟩, ⟨52, "DU/1996/395"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1982/267"⟩, ⟨0, "DU/1986/1"⟩, ⟨0, "DU/1990/58"⟩, ⟨0, "DU/1990/506"⟩, ⟨0, "DU/1991/422"⟩, ⟨0, "DU/1992/321"⟩, ⟨0, "DU/1994/339"⟩, ⟨0, "DU/1994/516"⟩, ⟨0, "DU/1995/17"⟩, ⟨17, "DU/1983/145"⟩, ⟨17, "DU/1986/202"⟩, ⟨17, "DU/1995/17"⟩, ⟨17, "DU/1973/225"⟩, ⟨23, "DU/1983/144"⟩, ⟨23, "DU/1991/422"⟩, ⟨23, "DU/1995/17"⟩, ⟨23, "DU/1975/105"⟩, ⟨26, "DU/1995/333"⟩, ⟨26, "DU/1995/617"⟩, ⟨26, "DU/1975/232"⟩, ⟨31, "DU/1983/135"⟩, ⟨31, "DU/1995/17"⟩, ⟨34, "DU/1989/250"⟩, ⟨34, "DU/1995/17"⟩, ⟨34, "DU/1976/235"⟩, ⟨42, "DU/1989/156"⟩, ⟨42, "DU/1995/17"⟩, ⟨45, "DU/1991/201"⟩, ⟨45, "DU/1991/472"⟩, ⟨45, "DU/1993/50"⟩, ⟨45, "DU/1995/1"⟩, ⟨45, "DU/1995/577"⟩, ⟨52, "DU/1991/450"⟩, ⟨52, "DU/1993/583"⟩, ⟨52, "DU/1995/17"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_461
