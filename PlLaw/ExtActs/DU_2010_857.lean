import PlLaw.Ext

/-! DU/2010/857: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_857
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2005/1298" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2017/1051" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1989/104"⟩, ⟨13, "DU/1960/168"⟩, ⟨36, "DU/1989/104"⟩, ⟨52, "DU/1997/553"⟩, ⟨53, "DU/1997/553"⟩, ⟨57, "DU/1998/1016"⟩, ⟨59, "DU/1998/1016"⟩, ⟨67, "DU/1997/553"⟩, ⟨70, "DU/1997/553"⟩, ⟨71, "DU/1997/553"⟩, ⟨112, "DU/2017/1051"⟩, ⟨116, "DU/1994/83"⟩, ⟨124, "DU/1960/168"⟩, ⟨125, "DU/1960/168"⟩, ⟨142, "DU/1960/168"⟩, ⟨143, "DU/1960/168"⟩, ⟨173, "DU/2009/1240"⟩, ⟨185, "DU/2018/646"⟩, ⟨191, "DU/2003/873"⟩, ⟨191, "DU/2009/1240"⟩, ⟨192, "DU/2003/873"⟩, ⟨274, "DU/1998/887"⟩, ⟨274, "DU/2025/620"⟩, ⟨353, "DU/2017/59"⟩, ⟨370, "DU/2011/814"⟩, ⟨384, "DU/2005/565"⟩, ⟨423, "DU/2001/627"⟩, ⟨449, "DU/1964/296"⟩, ⟨492, "DU/1964/296"⟩, ⟨547, "DU/1989/104"⟩, ⟨562, "DU/1989/104"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨579, "DU/1996/113"⟩, ⟨580, "DU/2005/1298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_857
