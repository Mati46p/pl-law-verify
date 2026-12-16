import PlLaw.Ext

/-! DU/2018/770: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_770
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2018/1309" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/770" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/1326" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2023/1144" => .uchylony
  | "DU/2023/1357" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1532" => .obowiazujacy
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1691" => .uchylony
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/2699" => .obowiazujacy
  | "DU/2023/285" => .uchylony
  | "DU/2023/773" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1860"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2018/770"⟩, ⟨1, "DU/2023/1860"⟩, ⟨39, "DU/2023/1532"⟩, ⟨39, "DU/2023/1860"⟩, ⟨39, "DU/2019/1326"⟩, ⟨39, "DU/2005/1398"⟩, ⟨39, "DU/2004/2702"⟩, ⟨43, "DU/2005/1398"⟩, ⟨47, "DU/1964/296"⟩, ⟨53, "DU/1974/141"⟩, ⟨55, "DU/1964/296"⟩, ⟨82, "DU/2023/1860"⟩, ⟨82, "DU/2023/2699"⟩, ⟨82, "DU/2020/2320"⟩, ⟨110, "DU/1964/296"⟩, ⟨112, "DU/1964/296"⟩, ⟨118, "DU/1995/439"⟩, ⟨119, "DU/1995/439"⟩, ⟨125, "DU/1964/296"⟩, ⟨126, "DU/1964/296"⟩, ⟨151, "DU/2023/1860"⟩, ⟨151, "DU/2018/771"⟩, ⟨152, "DU/2018/771"⟩, ⟨153, "DU/2018/771"⟩, ⟨158, "DU/1964/296"⟩, ⟨165, "DU/2005/1398"⟩, ⟨171, "DU/2018/771"⟩, ⟨177, "DU/1964/296"⟩, ⟨185, "DU/2018/1309"⟩, ⟨185, "DU/2018/1669"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1357"⟩, ⟨39, "DU/2023/1144"⟩, ⟨47, "DU/2023/1550"⟩, ⟨53, "DU/2023/1465"⟩, ⟨82, "DU/2023/285"⟩, ⟨118, "DU/2023/773"⟩, ⟨151, "DU/2023/1691"⟩, ⟨185, "DU/1997/882"⟩, ⟨188, "DU/1997/882"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_770
