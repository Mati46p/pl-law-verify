import PlLaw.Ext

/-! DU/2021/355: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_355
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1180" => .obowiazujacy
  | "DU/2020/1400" => .uchylony
  | "DU/2020/1639" => .obowiazujacy
  | "DU/2020/2080" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/794" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/895" => .uchylony
  | "DU/2021/187" => .obowiazujacy
  | "DU/2021/328" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1538"⟩, ⟨33, "DU/2020/2320"⟩, ⟨33, "DU/2005/1537"⟩, ⟨39, "DU/2005/1539"⟩, ⟨43, "DU/2020/1639"⟩, ⟨43, "DU/2011/1175"⟩, ⟨44, "DU/2020/1180"⟩, ⟨44, "DU/2020/2320"⟩, ⟨44, "DU/2015/1844"⟩, ⟨59, "DU/2019/1798"⟩, ⟨59, "DU/2020/288"⟩, ⟨59, "DU/2020/875"⟩, ⟨59, "DU/2020/1086"⟩, ⟨59, "DU/2021/187"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/328"⟩, ⟨33, "DU/2020/1400"⟩, ⟨39, "DU/2020/2080"⟩, ⟨43, "DU/2020/794"⟩, ⟨44, "DU/2020/895"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_355
