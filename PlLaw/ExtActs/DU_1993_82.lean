import PlLaw.Ext

/-! DU/1993/82: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_82
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1980/111" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1991/253" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1992/359" => .uchylony
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/637" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2017/1055" => .uchylony
  | "DU/2017/1201" => .uchylony
  | "DU/2017/1503" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2017/2152" => .uchylony
  | "DU/2017/624" => .obowiazujacy
  | "DU/2018/200" => .uchylony
  | "DU/2018/512" => .uchylony
  | "DU/2018/685" => .obowiazujacy
  | "DU/2018/702" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/82"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/1996/561"⟩, ⟨2, "DU/1996/775"⟩, ⟨3, "DU/1997/603"⟩, ⟨4, "DU/1997/943"⟩, ⟨4, "DU/1998/1122"⟩, ⟨5, "DU/2001/637"⟩, ⟨6, "DU/2005/1539"⟩, ⟨7, "DU/2017/624"⟩, ⟨7, "DU/2017/1503"⟩, ⟨9, "DU/1993/82"⟩, ⟨10, "DU/1996/561"⟩, ⟨10, "DU/1996/775"⟩, ⟨11, "DU/1997/603"⟩, ⟨12, "DU/1997/943"⟩, ⟨12, "DU/1998/1122"⟩, ⟨13, "DU/2001/637"⟩, ⟨14, "DU/2005/1539"⟩, ⟨15, "DU/2017/624"⟩, ⟨74, "DU/1993/29"⟩, ⟨75, "DU/1991/350"⟩, ⟨80, "DU/1964/93"⟩, ⟨135, "DU/2018/702"⟩, ⟨135, "DU/1996/561"⟩, ⟨147, "DU/1964/296"⟩, ⟨159, "DU/1966/151"⟩, ⟨159, "DU/1964/296"⟩, ⟨205, "DU/1964/93"⟩, ⟨207, "DU/2018/685"⟩, ⟨207, "DU/2005/1539"⟩, ⟨224, "DU/1981/122"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨66, "DU/1990/298"⟩, ⟨66, "DU/1991/253"⟩, ⟨66, "DU/1991/480"⟩, ⟨73, "DU/1980/111"⟩, ⟨74, "DU/1992/359"⟩, ⟨74, "DU/1989/21"⟩, ⟨75, "DU/2018/200"⟩, ⟨135, "DU/2017/1055"⟩, ⟨159, "DU/2017/1201"⟩, ⟨207, "DU/2018/512"⟩, ⟨224, "DU/2017/2152"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_82
