import PlLaw.Ext

/-! DU/2021/1090: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1090
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1575" => .uchylony
  | "DU/2020/1578" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/187" => .obowiazujacy
  | "DU/2021/355" => .obowiazujacy
  | "DU/2021/850" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1578"⟩, ⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2021/11"⟩, ⟨0, "DU/1964/296"⟩, ⟨4, "DU/2018/771"⟩, ⟨5, "DU/2019/1798"⟩, ⟨5, "DU/2020/288"⟩, ⟨5, "DU/2020/875"⟩, ⟨5, "DU/2020/1086"⟩, ⟨5, "DU/2021/187"⟩, ⟨5, "DU/2021/355"⟩, ⟨8, "DU/2020/374"⟩, ⟨16, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1575"⟩, ⟨4, "DU/2021/850"⟩, ⟨8, "DU/2020/1842"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1090
