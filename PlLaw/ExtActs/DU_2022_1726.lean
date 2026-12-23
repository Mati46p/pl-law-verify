import PlLaw.Ext

/-! DU/2022/1726: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1726
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2020/358" => .uchylony
  | "DU/2021/1070" => .uchylony
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/2008" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/541" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1250" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/659" => .uchylony
  | "DU/2022/672" => .uchylony
  | "DU/2022/699" => .uchylony
  | "DU/2022/916" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/2052"⟩, ⟨0, "DU/2021/2269"⟩, ⟨0, "DU/2021/2328"⟩, ⟨0, "DU/1971/114"⟩, ⟨9, "DU/1991/335"⟩, ⟨15, "DU/1991/444"⟩, ⟨16, "DU/2022/1079"⟩, ⟨16, "DU/1994/627"⟩, ⟨17, "DU/1997/553"⟩, ⟨31, "DU/2021/1177"⟩, ⟨31, "DU/2022/1488"⟩, ⟨31, "DU/2002/1661"⟩, ⟨35, "DU/2004/880"⟩, ⟨39, "DU/2022/1250"⟩, ⟨39, "DU/2013/21"⟩, ⟨42, "DU/2016/1920"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/2008"⟩, ⟨9, "DU/2021/1070"⟩, ⟨15, "DU/2022/672"⟩, ⟨16, "DU/2022/659"⟩, ⟨17, "DU/2022/1138"⟩, ⟨31, "DU/2020/358"⟩, ⟨35, "DU/2022/916"⟩, ⟨39, "DU/2022/699"⟩, ⟨42, "DU/2021/541"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1726
