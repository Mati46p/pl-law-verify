import PlLaw.Ext

/-! DU/1985/91: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_91
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1932/357" => .uchylony
  | "DU/1934/976" => .uchylony
  | "DU/1951/110" => .uchylony
  | "DU/1961/33" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2168" => .uchylony
  | "DU/2019/2418" => .uchylony
  | "DU/2020/1863" => .uchylony
  | "DU/2020/333" => .uchylony
  | "DU/2020/537" => .uchylony
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2021/2233" => .uchylony
  | "DU/2021/2368" => .obowiazujacy
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/2448" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/258" => .obowiazujacy
  | "DU/2022/514" => .uchylony
  | "DU/2022/88" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1718"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1985/91"⟩, ⟨1, "DU/2021/1718"⟩, ⟨46, "DU/2021/1718"⟩, ⟨77, "DU/2021/1718"⟩, ⟨114, "DU/2021/2368"⟩, ⟨114, "DU/2022/88"⟩, ⟨114, "DU/2022/258"⟩, ⟨114, "DU/2017/1566"⟩, ⟨119, "DU/1991/464"⟩, ⟨182, "DU/1984/268"⟩, ⟨188, "DU/1964/93"⟩, ⟨347, "DU/2021/2490"⟩, ⟨347, "DU/2001/43"⟩, ⟨364, "DU/2021/2447"⟩, ⟨364, "DU/2021/2448"⟩, ⟨364, "DU/1982/214"⟩, ⟨371, "DU/2019/125"⟩, ⟨405, "DU/2021/2447"⟩, ⟨405, "DU/2013/628"⟩, ⟨406, "DU/2013/628"⟩, ⟨407, "DU/2013/628"⟩, ⟨432, "DU/2019/125"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/2168"⟩, ⟨114, "DU/2021/2233"⟩, ⟨119, "DU/2022/514"⟩, ⟨182, "DU/2020/333"⟩, ⟨347, "DU/2020/1863"⟩, ⟨364, "DU/2020/537"⟩, ⟨405, "DU/2019/2418"⟩, ⟨513, "DU/1932/357"⟩, ⟨513, "DU/1934/976"⟩, ⟨513, "DU/1951/110"⟩, ⟨513, "DU/1961/33"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_91
