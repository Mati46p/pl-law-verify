import PlLaw.Ext

/-! DU/2018/1443: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1443
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2017/1139" => .obowiazujacy
  | "DU/2017/1767" => .uchylony
  | "DU/2017/2188" => .uchylony
  | "DU/2017/2243" => .uchylony
  | "DU/2017/2291" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1045" => .obowiazujacy
  | "DU/2018/23" => .uchylony
  | "DU/2018/3" => .obowiazujacy
  | "DU/2018/389" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/624" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2018/847" => .obowiazujacy
  | "DU/2018/848" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1070"⟩, ⟨73, "DU/2017/2265"⟩, ⟨73, "DU/2018/3"⟩, ⟨73, "DU/2018/5"⟩, ⟨73, "DU/1997/753"⟩, ⟨74, "DU/2018/3"⟩, ⟨74, "DU/2002/1269"⟩, ⟨78, "DU/2018/1045"⟩, ⟨78, "DU/2009/157"⟩, ⟨97, "DU/2018/848"⟩, ⟨97, "DU/2018/1045"⟩, ⟨97, "DU/2011/714"⟩, ⟨108, "DU/2018/5"⟩, ⟨108, "DU/2018/1000"⟩, ⟨108, "DU/2016/177"⟩, ⟨124, "DU/2017/1139"⟩, ⟨125, "DU/2018/5"⟩, ⟨125, "DU/2018/650"⟩, ⟨125, "DU/2018/771"⟩, ⟨125, "DU/2018/847"⟩, ⟨125, "DU/2018/848"⟩, ⟨125, "DU/2018/1045"⟩, ⟨133, "DU/2018/771"⟩, ⟨140, "DU/2018/398"⟩, ⟨140, "DU/2018/723"⟩, ⟨140, "DU/1991/91"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/23"⟩, ⟨73, "DU/2017/2243"⟩, ⟨74, "DU/2017/2188"⟩, ⟨78, "DU/2018/624"⟩, ⟨97, "DU/2018/389"⟩, ⟨108, "DU/2017/1767"⟩, ⟨140, "DU/2017/2291"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1443
