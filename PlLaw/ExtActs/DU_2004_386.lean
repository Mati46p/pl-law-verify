import PlLaw.Ext

/-! DU/2004/386: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_386
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/223" => .uchylony
  | "DU/1994/2" => .uchylony
  | "DU/1994/473" => .obowiazujacy
  | "DU/1996/404" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/951" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/1322" => .uchylony
  | "DU/2001/1446" => .uchylony
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/810" => .uchylony
  | "DU/2001/83" => .uchylony
  | "DU/2001/875" => .obowiazujacy
  | "DU/2002/1085" => .uchylony
  | "DU/2002/1086" => .uchylony
  | "DU/2002/2059" => .uchylony
  | "DU/2003/1611" => .obowiazujacy
  | "DU/2003/197" => .uchylony
  | "DU/2003/199" => .uchylony
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/923" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/40" => .uchylony
  | "DU/2004/76" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨36, "DU/1960/168"⟩, ⟨76, "DU/1997/926"⟩, ⟨82, "DU/1964/296"⟩, ⟨157, "DU/2004/76"⟩, ⟨221, "DU/1997/926"⟩, ⟨304, "DU/1994/473"⟩, ⟨304, "DU/1996/724"⟩, ⟨304, "DU/1997/770"⟩, ⟨314, "DU/2000/959"⟩, ⟨315, "DU/2001/44"⟩, ⟨318, "DU/2003/1611"⟩, ⟨319, "DU/2003/2273"⟩, ⟨337, "DU/2003/2221"⟩, ⟨366, "DU/1974/141"⟩, ⟨368, "DU/2003/717"⟩, ⟨368, "DU/1996/492"⟩, ⟨376, "DU/2001/320"⟩, ⟨376, "DU/2001/875"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨303, "DU/1994/2"⟩, ⟨304, "DU/2001/810"⟩, ⟨305, "DU/2003/197"⟩, ⟨305, "DU/1996/404"⟩, ⟨313, "DU/2000/550"⟩, ⟨336, "DU/2004/40"⟩, ⟨340, "DU/2001/83"⟩, ⟨340, "DU/2004/177"⟩, ⟨368, "DU/2003/199"⟩, ⟨376, "DU/1997/951"⟩, ⟨376, "DU/2000/550"⟩, ⟨376, "DU/2001/1446"⟩, ⟨376, "DU/2002/1085"⟩, ⟨376, "DU/2002/2059"⟩, ⟨376, "DU/2004/40"⟩, ⟨376, "DU/1990/223"⟩, ⟨377, "DU/2001/83"⟩, ⟨377, "DU/2004/177"⟩, ⟨378, "DU/2001/810"⟩, ⟨378, "DU/2001/1322"⟩, ⟨378, "DU/2002/1086"⟩, ⟨378, "DU/2003/923"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_386
