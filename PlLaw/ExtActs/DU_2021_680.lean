import PlLaw.Ext

/-! DU/2021/680: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_680
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2020/1180" => .obowiazujacy
  | "DU/2020/1198" => .uchylony
  | "DU/2020/1896" => .uchylony
  | "DU/2020/2059" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2419" => .obowiazujacy
  | "DU/2020/842" => .uchylony
  | "DU/2020/895" => .uchylony
  | "DU/2021/102" => .uchylony
  | "DU/2021/140" => .uchylony
  | "DU/2021/328" => .uchylony
  | "DU/2021/355" => .obowiazujacy
  | "DU/2021/432" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2020/2419"⟩, ⟨0, "DU/2021/432"⟩, ⟨0, "DU/1997/939"⟩, ⟨114, "DU/2000/1252"⟩, ⟨115, "DU/2003/594"⟩, ⟨116, "DU/2021/355"⟩, ⟨116, "DU/2005/1538"⟩, ⟨178, "DU/2006/1119"⟩, ⟨186, "DU/2015/1513"⟩, ⟨259, "DU/2020/1180"⟩, ⟨259, "DU/2020/2320"⟩, ⟨259, "DU/2021/355"⟩, ⟨259, "DU/2015/1844"⟩, ⟨260, "DU/2016/996"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1896"⟩, ⟨114, "DU/2021/102"⟩, ⟨115, "DU/2020/1198"⟩, ⟨116, "DU/2021/328"⟩, ⟨178, "DU/2020/2059"⟩, ⟨186, "DU/2021/140"⟩, ⟨259, "DU/2020/895"⟩, ⟨260, "DU/2020/842"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_680
