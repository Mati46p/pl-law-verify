import PlLaw.Ext

/-! DU/2002/1360: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1360
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1928/343" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1993/250" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/2275" => .uchylony
  | "DU/2004/881" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1344" => .uchylony
  | "DU/2021/1565" => .uchylony
  | "DU/2021/162" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/222" => .uchylony
  | "DU/2022/1570" => .obowiazujacy
  | "DU/2022/1854" => .uchylony
  | "DU/2022/2068" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/974"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/1360"⟩, ⟨1, "DU/2022/974"⟩, ⟨129, "DU/2005/565"⟩, ⟨130, "DU/2022/2068"⟩, ⟨130, "DU/2001/636"⟩, ⟨204, "DU/2016/542"⟩, ⟨209, "DU/2021/2105"⟩, ⟨209, "DU/2022/24"⟩, ⟨209, "DU/2022/974"⟩, ⟨209, "DU/2022/1570"⟩, ⟨209, "DU/2018/646"⟩, ⟨232, "DU/2005/565"⟩, ⟨329, "DU/1960/168"⟩, ⟨333, "DU/2004/881"⟩, ⟨359, "DU/2001/636"⟩, ⟨359, "DU/2002/676"⟩, ⟨359, "DU/2002/1360"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1344"⟩, ⟨22, "DU/2021/1565"⟩, ⟨22, "DU/2010/679"⟩, ⟨204, "DU/2022/1854"⟩, ⟨209, "DU/2021/162"⟩, ⟨334, "DU/2021/222"⟩, ⟨334, "DU/2003/2275"⟩, ⟨357, "DU/1928/343"⟩, ⟨359, "DU/2000/489"⟩, ⟨360, "DU/1993/250"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1360
