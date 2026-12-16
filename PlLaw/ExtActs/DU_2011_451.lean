import PlLaw.Ext

/-! DU/2011/451: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_451
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1379" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2011/451" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1926" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/24" => .uchylony
  | "DU/2022/1110" => .uchylony
  | "DU/2022/1138" => .uchylony
  | "DU/2022/2132" => .uchylony
  | "DU/2022/2258" => .uchylony
  | "DU/2022/2301" => .uchylony
  | "DU/2022/902" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2023/497" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2023/650" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/826" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/605"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/451"⟩, ⟨1, "DU/2023/605"⟩, ⟨5, "DU/2023/605"⟩, ⟨5, "DU/2023/650"⟩, ⟨5, "DU/2001/1381"⟩, ⟨7, "DU/2015/1926"⟩, ⟨9, "DU/2001/1381"⟩, ⟨60, "DU/1964/93"⟩, ⟨96, "DU/2022/974"⟩, ⟨112, "DU/2023/588"⟩, ⟨112, "DU/2006/1225"⟩, ⟨117, "DU/2001/1381"⟩, ⟨139, "DU/2022/902"⟩, ⟨139, "DU/2001/1198"⟩, ⟨157, "DU/2001/1381"⟩, ⟨158, "DU/2011/696"⟩, ⟨170, "DU/2001/1381"⟩, ⟨213, "DU/2023/803"⟩, ⟨213, "DU/1960/168"⟩, ⟨226, "DU/2001/1381"⟩, ⟨235, "DU/1997/553"⟩, ⟨251, "DU/1960/168"⟩, ⟨252, "DU/2023/497"⟩, ⟨252, "DU/1997/679"⟩, ⟨267, "DU/2023/605"⟩, ⟨272, "DU/2023/605"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2258"⟩, ⟨5, "DU/2022/2301"⟩, ⟨7, "DU/2021/24"⟩, ⟨112, "DU/2022/2132"⟩, ⟨158, "DU/2023/826"⟩, ⟨213, "DU/2023/775"⟩, ⟨235, "DU/2022/1138"⟩, ⟨252, "DU/2022/1110"⟩, ⟨308, "DU/2001/1379"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_451
