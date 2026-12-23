import PlLaw.Ext

/-! DU/2002/1271: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1271
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/282" => .uchylony
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/146" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1989/155" => .obowiazujacy
  | "DU/1989/158" => .uchylony
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/398" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/17" => .obowiazujacy
  | "DU/1991/178" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1994/593" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/121" => .obowiazujacy
  | "DU/1995/368" => .uchylony
  | "DU/1995/59" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/3" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/163" => .obowiazujacy
  | "DU/1997/443" => .uchylony
  | "DU/1997/494" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/1999/95" => .uchylony
  | "DU/2000/179" => .uchylony
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1188" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1352" => .uchylony
  | "DU/2001/1450" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/477" => .uchylony
  | "DU/2001/499" => .uchylony
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/907" => .obowiazujacy
  | "DU/2002/1063" => .uchylony
  | "DU/2002/1177" => .uchylony
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1301" => .obowiazujacy
  | "DU/2002/985" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1960/168"⟩, ⟨11, "DU/1964/296"⟩, ⟨14, "DU/1966/151"⟩, ⟨16, "DU/1982/124"⟩, ⟨21, "DU/1982/145"⟩, ⟨27, "DU/1982/214"⟩, ⟨31, "DU/1984/24"⟩, ⟨35, "DU/1960/168"⟩, ⟨36, "DU/1989/155"⟩, ⟨42, "DU/1990/95"⟩, ⟨44, "DU/1990/191"⟩, ⟨51, "DU/1990/462"⟩, ⟨52, "DU/1991/17"⟩, ⟨57, "DU/1991/27"⟩, ⟨59, "DU/1991/179"⟩, ⟨61, "DU/1991/335"⟩, ⟨64, "DU/1991/400"⟩, ⟨70, "DU/1994/593"⟩, ⟨77, "DU/1995/59"⟩, ⟨77, "DU/1960/168"⟩, ⟨78, "DU/1995/121"⟩, ⟨81, "DU/1995/654"⟩, ⟨82, "DU/1996/3"⟩, ⟨83, "DU/1996/189"⟩, ⟨85, "DU/1996/475"⟩, ⟨89, "DU/1997/152"⟩, ⟨91, "DU/1997/163"⟩, ⟨94, "DU/1997/494"⟩, ⟨101, "DU/1997/741"⟩, ⟨105, "DU/1997/753"⟩, ⟨106, "DU/1997/934"⟩, ⟨110, "DU/1997/926"⟩, ⟨119, "DU/1997/939"⟩, ⟨125, "DU/1997/940"⟩, ⟨126, "DU/1998/578"⟩, ⟨127, "DU/1998/576"⟩, ⟨132, "DU/1998/1016"⟩, ⟨133, "DU/1998/1124"⟩, ⟨147, "DU/1999/412"⟩, ⟨153, "DU/2001/508"⟩, ⟨163, "DU/2000/985"⟩, ⟨177, "DU/2001/42"⟩, ⟨189, "DU/2001/509"⟩, ⟨201, "DU/2001/627"⟩, ⟨205, "DU/2001/1070"⟩, ⟨206, "DU/2001/1071"⟩, ⟨219, "DU/2001/907"⟩, ⟨226, "DU/2001/1198"⟩, ⟨226, "DU/2002/1270"⟩, ⟨228, "DU/2002/985"⟩, ⟨236, "DU/2002/1301"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1995/368"⟩, ⟨15, "DU/1974/282"⟩, ⟨20, "DU/1982/146"⟩, ⟨35, "DU/1985/170"⟩, ⟨39, "DU/1989/158"⟩, ⟨45, "DU/1990/297"⟩, ⟨47, "DU/1990/385"⟩, ⟨50, "DU/1990/398"⟩, ⟨58, "DU/1991/178"⟩, ⟨65, "DU/1991/442"⟩, ⟨69, "DU/1994/96"⟩, ⟨84, "DU/1996/283"⟩, ⟨92, "DU/1997/443"⟩, ⟨109, "DU/1997/883"⟩, ⟨128, "DU/1998/1014"⟩, ⟨131, "DU/1999/483"⟩, ⟨134, "DU/1999/95"⟩, ⟨148, "DU/1999/802"⟩, ⟨151, "DU/2000/179"⟩, ⟨185, "DU/2001/298"⟩, ⟨186, "DU/2001/477"⟩, ⟨200, "DU/2001/499"⟩, ⟨204, "DU/2001/1188"⟩, ⟨211, "DU/2001/1082"⟩, ⟨223, "DU/2001/1352"⟩, ⟨227, "DU/2001/1450"⟩, ⟨232, "DU/2002/1063"⟩, ⟨235, "DU/2002/1177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1271
