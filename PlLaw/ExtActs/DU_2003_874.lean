import PlLaw.Ext

/-! DU/2003/874: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_874
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/162" => .uchylony
  | "DU/1967/110" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2000/959" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/1114" => .uchylony
  | "DU/2001/123" => .uchylony
  | "DU/2001/209" => .uchylony
  | "DU/2001/855" => .uchylony
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/1683" => .obowiazujacy
  | "DU/2002/1955" => .obowiazujacy
  | "DU/2002/205" => .uchylony
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/517" => .obowiazujacy
  | "DU/2002/84" => .uchylony
  | "DU/2002/88" => .uchylony
  | "DU/2003/148" => .uchylony
  | "DU/2003/391" => .uchylony
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/660" => .uchylony
  | "DU/2003/760" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2003/873"⟩, ⟨9, "DU/2002/1955"⟩, ⟨11, "DU/1989/104"⟩, ⟨12, "DU/2002/1683"⟩, ⟨12, "DU/1991/31"⟩, ⟨17, "DU/1991/350"⟩, ⟨27, "DU/2002/364"⟩, ⟨27, "DU/1991/493"⟩, ⟨28, "DU/1992/86"⟩, ⟨30, "DU/2003/873"⟩, ⟨37, "DU/2002/253"⟩, ⟨37, "DU/2002/517"⟩, ⟨37, "DU/1993/34"⟩, ⟨41, "DU/1997/43"⟩, ⟨42, "DU/1997/769"⟩, ⟨47, "DU/1997/741"⟩, ⟨51, "DU/1997/943"⟩, ⟨52, "DU/1998/930"⟩, ⟨55, "DU/2003/594"⟩, ⟨56, "DU/2003/873"⟩, ⟨61, "DU/2000/959"⟩, ⟨64, "DU/2002/1674"⟩, ⟨76, "DU/2003/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1933/162"⟩, ⟨9, "DU/2002/88"⟩, ⟨9, "DU/2003/391"⟩, ⟨9, "DU/1967/110"⟩, ⟨10, "DU/2002/205"⟩, ⟨10, "DU/1967/220"⟩, ⟨11, "DU/2001/855"⟩, ⟨12, "DU/2002/84"⟩, ⟨17, "DU/2000/176"⟩, ⟨27, "DU/2001/123"⟩, ⟨28, "DU/2000/654"⟩, ⟨37, "DU/2001/1114"⟩, ⟨38, "DU/1993/50"⟩, ⟨42, "DU/2001/209"⟩, ⟨47, "DU/2000/543"⟩, ⟨51, "DU/1999/928"⟩, ⟨55, "DU/2003/148"⟩, ⟨55, "DU/2003/391"⟩, ⟨55, "DU/1998/1014"⟩, ⟨60, "DU/2000/960"⟩, ⟨64, "DU/2003/760"⟩, ⟨65, "DU/2003/391"⟩, ⟨65, "DU/2003/660"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_874
