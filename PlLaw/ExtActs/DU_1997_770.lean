import PlLaw.Ext

/-! DU/1997/770: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_770
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1965/102" => .uchylony
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1972/272" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1980/111" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/146" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1989/175" => .uchylony
  | "DU/1989/194" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1989/22" => .uchylony
  | "DU/1989/434" => .uchylony
  | "DU/1989/92" => .obowiazujacy
  | "DU/1990/223" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/398" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1990/89" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/28" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/332" => .uchylony
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/452" => .uchylony
  | "DU/1992/341" => .uchylony
  | "DU/1992/498" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/205" => .uchylony
  | "DU/1993/248" => .uchylony
  | "DU/1993/250" => .uchylony
  | "DU/1993/251" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/584" => .uchylony
  | "DU/1993/600" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/369" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/473" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1995/446" => .uchylony
  | "DU/1995/474" => .uchylony
  | "DU/1995/59" => .obowiazujacy
  | "DU/1995/60" => .obowiazujacy
  | "DU/1995/724" => .uchylony
  | "DU/1996/113" => .uchylony
  | "DU/1996/3" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/352" => .uchylony
  | "DU/1996/404" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/406" => .obowiazujacy
  | "DU/1996/42" => .obowiazujacy
  | "DU/1996/489" => .uchylony
  | "DU/1996/55" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/1964/296"⟩, ⟨27, "DU/1964/296"⟩, ⟨39, "DU/1966/151"⟩, ⟨39, "DU/1964/296"⟩, ⟨40, "DU/1964/296"⟩, ⟨42, "DU/2001/733"⟩, ⟨43, "DU/2001/27"⟩, ⟨43, "DU/1994/388"⟩, ⟨50, "DU/1964/296"⟩, ⟨52, "DU/1964/296"⟩, ⟨71, "DU/1964/296"⟩, ⟨96, "DU/1974/141"⟩, ⟨100, "DU/1981/122"⟩, ⟨114, "DU/1982/210"⟩, ⟨115, "DU/1982/230"⟩, ⟨116, "DU/1984/24"⟩, ⟨130, "DU/1989/92"⟩, ⟨131, "DU/1989/163"⟩, ⟨133, "DU/1989/194"⟩, ⟨134, "DU/1989/195"⟩, ⟨136, "DU/1990/89"⟩, ⟨155, "DU/1990/462"⟩, ⟨159, "DU/1991/31"⟩, ⟨160, "DU/1991/179"⟩, ⟨161, "DU/1991/335"⟩, ⟨168, "DU/1991/350"⟩, ⟨169, "DU/1991/351"⟩, ⟨171, "DU/1991/444"⟩, ⟨177, "DU/1992/86"⟩, ⟨184, "DU/1993/34"⟩, ⟨191, "DU/1994/163"⟩, ⟨193, "DU/1994/398"⟩, ⟨194, "DU/1994/473"⟩, ⟨195, "DU/1994/600"⟩, ⟨214, "DU/1995/59"⟩, ⟨215, "DU/1995/60"⟩, ⟨222, "DU/1996/55"⟩, ⟨241, "DU/1996/3"⟩, ⟨242, "DU/1996/56"⟩, ⟨243, "DU/1996/42"⟩, ⟨248, "DU/1996/350"⟩, ⟨251, "DU/1996/406"⟩, ⟨253, "DU/1996/561"⟩, ⟨254, "DU/1996/622"⟩, ⟨255, "DU/1997/43"⟩, ⟨256, "DU/1997/44"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨76, "DU/1965/102"⟩, ⟨77, "DU/1967/220"⟩, ⟨81, "DU/1970/134"⟩, ⟨85, "DU/1972/272"⟩, ⟨97, "DU/1974/157"⟩, ⟨98, "DU/1980/6"⟩, ⟨99, "DU/1980/111"⟩, ⟨106, "DU/1982/146"⟩, ⟨117, "DU/1985/170"⟩, ⟨118, "DU/1986/202"⟩, ⟨119, "DU/1988/324"⟩, ⟨128, "DU/1989/21"⟩, ⟨129, "DU/1989/22"⟩, ⟨132, "DU/1989/175"⟩, ⟨135, "DU/1989/434"⟩, ⟨137, "DU/1990/88"⟩, ⟨149, "DU/1990/223"⟩, ⟨150, "DU/1990/344"⟩, ⟨153, "DU/1990/385"⟩, ⟨154, "DU/1990/398"⟩, ⟨156, "DU/1990/504"⟩, ⟨157, "DU/1991/18"⟩, ⟨158, "DU/1991/28"⟩, ⟨162, "DU/1991/332"⟩, ⟨170, "DU/1991/442"⟩, ⟨172, "DU/1991/452"⟩, ⟨178, "DU/1992/341"⟩, ⟨179, "DU/1992/498"⟩, ⟨185, "DU/1993/248"⟩, ⟨186, "DU/1993/250"⟩, ⟨187, "DU/1993/251"⟩, ⟨188, "DU/1993/205"⟩, ⟨189, "DU/1993/584"⟩, ⟨190, "DU/1993/600"⟩, ⟨192, "DU/1994/369"⟩, ⟨206, "DU/1995/1"⟩, ⟨210, "DU/1995/2"⟩, ⟨216, "DU/1995/474"⟩, ⟨219, "DU/1995/446"⟩, ⟨223, "DU/1995/724"⟩, ⟨246, "DU/1996/113"⟩, ⟨247, "DU/1996/352"⟩, ⟨249, "DU/1996/404"⟩, ⟨250, "DU/1996/405"⟩, ⟨252, "DU/1996/489"⟩, ⟨257, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_770
