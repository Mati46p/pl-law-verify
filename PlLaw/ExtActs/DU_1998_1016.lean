import PlLaw.Ext

/-! DU/1998/1016: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_1016
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/98" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1985/262" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1991/149" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/194" => .uchylony
  | "DU/1991/195" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/443" => .obowiazujacy
  | "DU/1991/461" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1993/1" => .uchylony
  | "DU/1993/344" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/344" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1994/70" => .uchylony
  | "DU/1995/143" => .obowiazujacy
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/390" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/701" => .obowiazujacy
  | "DU/1996/175" => .uchylony
  | "DU/1996/269" => .obowiazujacy
  | "DU/1996/315" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/621" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/1042" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/443" => .uchylony
  | "DU/1997/467" => .uchylony
  | "DU/1997/469" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/589" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1997/950" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/607" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/860" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1991/149"⟩, ⟨4, "DU/1993/159"⟩, ⟨4, "DU/1995/143"⟩, ⟨4, "DU/1998/604"⟩, ⟨134, "DU/1998/715"⟩, ⟨134, "DU/1998/860"⟩, ⟨179, "DU/1998/204"⟩, ⟨179, "DU/1998/668"⟩, ⟨179, "DU/1991/75"⟩, ⟨201, "DU/1991/461"⟩, ⟨201, "DU/1992/254"⟩, ⟨201, "DU/1994/214"⟩, ⟨201, "DU/1995/515"⟩, ⟨201, "DU/1996/269"⟩, ⟨201, "DU/1996/496"⟩, ⟨201, "DU/1996/775"⟩, ⟨201, "DU/1997/554"⟩, ⟨201, "DU/1997/943"⟩, ⟨201, "DU/1998/860"⟩, ⟨206, "DU/1960/168"⟩, ⟨222, "DU/1996/367"⟩, ⟨222, "DU/1997/557"⟩, ⟨222, "DU/1997/604"⟩, ⟨222, "DU/1997/679"⟩, ⟨222, "DU/1997/752"⟩, ⟨222, "DU/1997/782"⟩, ⟨222, "DU/1998/607"⟩, ⟨250, "DU/1981/101"⟩, ⟨250, "DU/1982/214"⟩, ⟨250, "DU/1987/123"⟩, ⟨250, "DU/1989/178"⟩, ⟨250, "DU/1991/443"⟩, ⟨250, "DU/1995/701"⟩, ⟨250, "DU/1996/350"⟩, ⟨250, "DU/1996/496"⟩, ⟨251, "DU/1982/214"⟩, ⟨251, "DU/1984/187"⟩, ⟨251, "DU/1988/132"⟩, ⟨251, "DU/1989/178"⟩, ⟨251, "DU/1990/121"⟩, ⟨251, "DU/1991/234"⟩, ⟨251, "DU/1991/400"⟩, ⟨251, "DU/1991/425"⟩, ⟨251, "DU/1992/254"⟩, ⟨251, "DU/1992/451"⟩, ⟨251, "DU/1994/704"⟩, ⟨251, "DU/1995/640"⟩, ⟨251, "DU/1996/496"⟩, ⟨251, "DU/1997/604"⟩, ⟨251, "DU/1997/943"⟩, ⟨251, "DU/1998/860"⟩, ⟨254, "DU/1983/173"⟩, ⟨254, "DU/1989/178"⟩, ⟨254, "DU/1996/496"⟩, ⟨254, "DU/1996/775"⟩, ⟨254, "DU/1997/554"⟩, ⟨254, "DU/1997/943"⟩, ⟨254, "DU/1998/668"⟩, ⟨263, "DU/1996/367"⟩, ⟨263, "DU/1997/557"⟩, ⟨263, "DU/1997/604"⟩, ⟨263, "DU/1997/679"⟩, ⟨263, "DU/1997/752"⟩, ⟨263, "DU/1997/782"⟩, ⟨263, "DU/1998/607"⟩, ⟨267, "DU/1994/591"⟩, ⟨267, "DU/1995/601"⟩, ⟨267, "DU/1995/640"⟩, ⟨267, "DU/1996/496"⟩, ⟨267, "DU/1996/621"⟩, ⟨267, "DU/1997/348"⟩, ⟨267, "DU/1997/484"⟩, ⟨267, "DU/1997/770"⟩, ⟨267, "DU/1997/775"⟩, ⟨267, "DU/1997/926"⟩, ⟨267, "DU/1997/943"⟩, ⟨267, "DU/1997/1042"⟩, ⟨268, "DU/1995/59"⟩, ⟨268, "DU/1996/315"⟩, ⟨268, "DU/1997/484"⟩, ⟨268, "DU/1997/589"⟩, ⟨268, "DU/1997/770"⟩, ⟨268, "DU/1998/966"⟩, ⟨269, "DU/1996/496"⟩, ⟨269, "DU/1998/756"⟩, ⟨278, "DU/1991/464"⟩, ⟨278, "DU/1992/254"⟩, ⟨278, "DU/1994/3"⟩, ⟨278, "DU/1994/163"⟩, ⟨278, "DU/1997/272"⟩, ⟨278, "DU/1997/661"⟩, ⟨278, "DU/1997/769"⟩, ⟨278, "DU/1997/943"⟩, ⟨278, "DU/1998/756"⟩, ⟨279, "DU/1982/214"⟩, ⟨279, "DU/1984/187"⟩, ⟨279, "DU/1988/132"⟩, ⟨279, "DU/1989/178"⟩, ⟨279, "DU/1990/121"⟩, ⟨279, "DU/1991/234"⟩, ⟨279, "DU/1991/400"⟩, ⟨279, "DU/1991/425"⟩, ⟨279, "DU/1992/254"⟩, ⟨279, "DU/1992/451"⟩, ⟨279, "DU/1994/704"⟩, ⟨279, "DU/1995/640"⟩, ⟨279, "DU/1996/496"⟩, ⟨279, "DU/1997/604"⟩, ⟨279, "DU/1997/943"⟩, ⟨279, "DU/1998/860"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨134, "DU/1997/443"⟩, ⟨179, "DU/1997/950"⟩, ⟨180, "DU/1997/443"⟩, ⟨201, "DU/1990/180"⟩, ⟨201, "DU/1991/422"⟩, ⟨201, "DU/1995/17"⟩, ⟨201, "DU/1995/163"⟩, ⟨201, "DU/1997/153"⟩, ⟨201, "DU/1997/443"⟩, ⟨205, "DU/1997/443"⟩, ⟨222, "DU/1994/70"⟩, ⟨222, "DU/1994/509"⟩, ⟨222, "DU/1995/163"⟩, ⟨222, "DU/1997/944"⟩, ⟨222, "DU/1985/138"⟩, ⟨226, "DU/1985/138"⟩, ⟨250, "DU/1985/98"⟩, ⟨250, "DU/1985/262"⟩, ⟨250, "DU/1993/1"⟩, ⟨250, "DU/1995/163"⟩, ⟨250, "DU/1996/402"⟩, ⟨250, "DU/1996/647"⟩, ⟨250, "DU/1997/469"⟩, ⟨250, "DU/1997/883"⟩, ⟨251, "DU/1989/24"⟩, ⟨251, "DU/1996/402"⟩, ⟨251, "DU/1997/882"⟩, ⟨263, "DU/1994/70"⟩, ⟨263, "DU/1994/509"⟩, ⟨263, "DU/1995/163"⟩, ⟨263, "DU/1997/944"⟩, ⟨263, "DU/1985/138"⟩, ⟨267, "DU/1993/344"⟩, ⟨267, "DU/1994/344"⟩, ⟨267, "DU/1994/685"⟩, ⟨267, "DU/1995/390"⟩, ⟨267, "DU/1996/402"⟩, ⟨267, "DU/1996/647"⟩, ⟨267, "DU/1997/883"⟩, ⟨267, "DU/1991/18"⟩, ⟨268, "DU/1996/402"⟩, ⟨268, "DU/1997/153"⟩, ⟨268, "DU/1997/883"⟩, ⟨269, "DU/1995/163"⟩, ⟨269, "DU/1996/647"⟩, ⟨269, "DU/1997/883"⟩, ⟨269, "DU/1998/1014"⟩, ⟨278, "DU/1991/194"⟩, ⟨278, "DU/1996/175"⟩, ⟨278, "DU/1996/402"⟩, ⟨278, "DU/1997/467"⟩, ⟨278, "DU/1985/170"⟩, ⟨279, "DU/1989/24"⟩, ⟨279, "DU/1996/402"⟩, ⟨279, "DU/1997/882"⟩, ⟨280, "DU/1997/883"⟩, ⟨281, "DU/1984/98"⟩, ⟨281, "DU/1991/195"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1016
