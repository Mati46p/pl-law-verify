import PlLaw.Ext

/-! DU/2016/1948: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1948
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/10" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2016/1947" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1947"⟩, ⟨4, "DU/1964/296"⟩, ⟨14, "DU/1966/151"⟩, ⟨44, "DU/1980/18"⟩, ⟨45, "DU/1981/122"⟩, ⟨46, "DU/1982/147"⟩, ⟨49, "DU/1983/173"⟩, ⟨59, "DU/1983/207"⟩, ⟨62, "DU/1985/60"⟩, ⟨65, "DU/1989/10"⟩, ⟨66, "DU/1989/154"⟩, ⟨67, "DU/1989/163"⟩, ⟨68, "DU/1990/95"⟩, ⟨73, "DU/1990/179"⟩, ⟨77, "DU/1990/462"⟩, ⟨87, "DU/1991/91"⟩, ⟨88, "DU/1991/236"⟩, ⟨89, "DU/1991/350"⟩, ⟨93, "DU/2016/1947"⟩, ⟨105, "DU/1991/444"⟩, ⟨109, "DU/1992/86"⟩, ⟨115, "DU/1992/254"⟩, ⟨116, "DU/1992/450"⟩, ⟨117, "DU/1994/627"⟩, ⟨122, "DU/1995/433"⟩, ⟨123, "DU/1995/702"⟩, ⟨124, "DU/1997/926"⟩, ⟨129, "DU/2005/565"⟩, ⟨140, "DU/1996/475"⟩, ⟨149, "DU/1997/348"⟩, ⟨177, "DU/1997/555"⟩, ⟨182, "DU/1997/557"⟩, ⟨185, "DU/1997/602"⟩, ⟨222, "DU/1997/604"⟩, ⟨223, "DU/1997/724"⟩, ⟨224, "DU/1997/679"⟩, ⟨227, "DU/1997/776"⟩, ⟨228, "DU/1997/934"⟩, ⟨229, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨93, "DU/2009/1323"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1948
