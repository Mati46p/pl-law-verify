import PlLaw.Ext

/-! DU/2015/222: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_222
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/574" => .uchylony
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/2010/618"⟩, ⟨24, "DU/2010/619"⟩, ⟨45, "DU/2011/1368"⟩, ⟨51, "DU/1991/131"⟩, ⟨53, "DU/1960/168"⟩, ⟨66, "DU/2003/873"⟩, ⟨77, "DU/1991/131"⟩, ⟨149, "DU/2011/1368"⟩, ⟨161, "DU/2024/1221"⟩, ⟨348, "DU/1960/168"⟩, ⟨349, "DU/1960/168"⟩, ⟨741, "DU/2011/1368"⟩, ⟨764, "DU/1960/168"⟩, ⟨765, "DU/1960/168"⟩, ⟨832, "DU/2003/873"⟩, ⟨887, "DU/2021/1718"⟩, ⟨908, "DU/1974/141"⟩, ⟨919, "DU/1960/168"⟩, ⟨955, "DU/2021/1718"⟩, ⟨1014, "DU/2018/646"⟩, ⟨1067, "DU/2003/873"⟩, ⟨1086, "DU/1997/926"⟩, ⟨1133, "DU/2024/1222"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1122, "DU/2004/574"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_222
