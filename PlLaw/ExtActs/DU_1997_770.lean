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
def okRefs : List ExtRef := [⟨16, "DU/1964/296"⟩, ⟨27, "DU/1964/296"⟩, ⟨39, "DU/1966/151"⟩, ⟨39, "DU/1964/296"⟩, ⟨40, "DU/1964/296"⟩, ⟨42, "DU/2001/733"⟩, ⟨43, "DU/2001/27"⟩, ⟨43, "DU/1994/388"⟩, ⟨53, "DU/1964/296"⟩, ⟨54, "DU/1964/296"⟩, ⟨56, "DU/1964/296"⟩, ⟨78, "DU/1964/296"⟩, ⟨103, "DU/1974/141"⟩, ⟨109, "DU/1981/122"⟩, ⟨123, "DU/1982/210"⟩, ⟨124, "DU/1982/230"⟩, ⟨125, "DU/1984/24"⟩, ⟨139, "DU/1989/92"⟩, ⟨140, "DU/1989/163"⟩, ⟨142, "DU/1989/194"⟩, ⟨143, "DU/1989/195"⟩, ⟨145, "DU/1990/89"⟩, ⟨164, "DU/1990/462"⟩, ⟨168, "DU/1991/31"⟩, ⟨169, "DU/1991/179"⟩, ⟨170, "DU/1991/335"⟩, ⟨177, "DU/1991/350"⟩, ⟨178, "DU/1991/351"⟩, ⟨180, "DU/1991/444"⟩, ⟨186, "DU/1992/86"⟩, ⟨193, "DU/1993/34"⟩, ⟨200, "DU/1994/163"⟩, ⟨202, "DU/1994/398"⟩, ⟨203, "DU/1994/473"⟩, ⟨206, "DU/1994/600"⟩, ⟨225, "DU/1995/59"⟩, ⟨226, "DU/1995/60"⟩, ⟨233, "DU/1996/55"⟩, ⟨252, "DU/1996/3"⟩, ⟨253, "DU/1996/56"⟩, ⟨254, "DU/1996/42"⟩, ⟨259, "DU/1996/350"⟩, ⟨262, "DU/1996/406"⟩, ⟨264, "DU/1996/561"⟩, ⟨267, "DU/1996/622"⟩, ⟨268, "DU/1997/43"⟩, ⟨269, "DU/1997/44"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨83, "DU/1965/102"⟩, ⟨84, "DU/1967/220"⟩, ⟨88, "DU/1970/134"⟩, ⟨92, "DU/1972/272"⟩, ⟨104, "DU/1974/157"⟩, ⟨105, "DU/1980/6"⟩, ⟨106, "DU/1980/111"⟩, ⟨115, "DU/1982/146"⟩, ⟨126, "DU/1985/170"⟩, ⟨127, "DU/1986/202"⟩, ⟨128, "DU/1988/324"⟩, ⟨137, "DU/1989/21"⟩, ⟨138, "DU/1989/22"⟩, ⟨141, "DU/1989/175"⟩, ⟨144, "DU/1989/434"⟩, ⟨146, "DU/1990/88"⟩, ⟨158, "DU/1990/223"⟩, ⟨159, "DU/1990/344"⟩, ⟨162, "DU/1990/385"⟩, ⟨163, "DU/1990/398"⟩, ⟨165, "DU/1990/504"⟩, ⟨166, "DU/1991/18"⟩, ⟨167, "DU/1991/28"⟩, ⟨171, "DU/1991/332"⟩, ⟨179, "DU/1991/442"⟩, ⟨181, "DU/1991/452"⟩, ⟨187, "DU/1992/341"⟩, ⟨188, "DU/1992/498"⟩, ⟨194, "DU/1993/248"⟩, ⟨195, "DU/1993/250"⟩, ⟨196, "DU/1993/251"⟩, ⟨197, "DU/1993/205"⟩, ⟨198, "DU/1993/584"⟩, ⟨199, "DU/1993/600"⟩, ⟨201, "DU/1994/369"⟩, ⟨217, "DU/1995/1"⟩, ⟨221, "DU/1995/2"⟩, ⟨227, "DU/1995/474"⟩, ⟨230, "DU/1995/446"⟩, ⟨234, "DU/1995/724"⟩, ⟨257, "DU/1996/113"⟩, ⟨258, "DU/1996/352"⟩, ⟨260, "DU/1996/404"⟩, ⟨261, "DU/1996/405"⟩, ⟨263, "DU/1996/489"⟩, ⟨270, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_770
