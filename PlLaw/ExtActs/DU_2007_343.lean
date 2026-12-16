import PlLaw.Ext

/-! DU/2007/343: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_343
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/404" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1496" => .uchylony
  | "DU/2011/981" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1517" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2025/1168" => .obowiazujacy
  | "DU/2025/1303" => .obowiazujacy
  | "DU/2026/415" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨36, "DU/2006/1199"⟩, ⟨61, "DU/2009/11"⟩, ⟨68, "DU/1997/348"⟩, ⟨69, "DU/1997/348"⟩, ⟨100, "DU/2011/981"⟩, ⟨142, "DU/1994/591"⟩, ⟨143, "DU/1994/591"⟩, ⟨201, "DU/1994/591"⟩, ⟨202, "DU/1994/591"⟩, ⟨332, "DU/1997/348"⟩, ⟨333, "DU/1997/348"⟩, ⟨383, "DU/1997/348"⟩, ⟨384, "DU/1997/348"⟩, ⟨412, "DU/1960/168"⟩, ⟨467, "DU/1997/926"⟩, ⟨468, "DU/1997/926"⟩, ⟨518, "DU/1997/348"⟩, ⟨528, "DU/1997/348"⟩, ⟨552, "DU/2009/700"⟩, ⟨608, "DU/1997/348"⟩, ⟨610, "DU/1997/348"⟩, ⟨633, "DU/1997/348"⟩, ⟨636, "DU/2009/1240"⟩, ⟨662, "DU/1997/348"⟩, ⟨665, "DU/1997/348"⟩, ⟨668, "DU/2009/1240"⟩, ⟨723, "DU/2018/646"⟩, ⟨829, "DU/2004/535"⟩, ⟨829, "DU/2006/1200"⟩, ⟨831, "DU/2006/1200"⟩, ⟨834, "DU/2006/1200"⟩, ⟨837, "DU/2006/1200"⟩, ⟨847, "DU/2006/1200"⟩, ⟨857, "DU/1997/348"⟩, ⟨872, "DU/1997/602"⟩, ⟨899, "DU/2010/1228"⟩, ⟨920, "DU/2021/255"⟩, ⟨1024, "DU/1997/348"⟩, ⟨1113, "DU/2006/1200"⟩, ⟨1169, "DU/1997/926"⟩, ⟨1182, "DU/1997/926"⟩, ⟨1201, "DU/2020/568"⟩, ⟨1201, "DU/2019/2019"⟩, ⟨1231, "DU/2025/1303"⟩, ⟨1233, "DU/2025/1168"⟩, ⟨1241, "DU/2019/1517"⟩, ⟨1242, "DU/2026/415"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1204, "DU/1996/404"⟩, ⟨1219, "DU/1996/404"⟩, ⟨1221, "DU/1996/404"⟩, ⟨1257, "DU/2010/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_343
