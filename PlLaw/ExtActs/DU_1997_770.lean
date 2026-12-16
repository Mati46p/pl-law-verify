import PlLaw.Ext

/-! DU/1997/770: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_770
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1965/102" => .uchylony
  | "DU/1966/151" => .obowiazujacy
  | "DU/1970/134" => .uchylony
  | "DU/1972/272" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1980/111" => .uchylony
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
  | "DU/1990/88" => .uchylony
  | "DU/1990/89" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/28" => .uchylony
  | "DU/1991/31" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨12, "DU/1964/296"⟩, ⟨22, "DU/1964/296"⟩, ⟨33, "DU/1966/151"⟩, ⟨33, "DU/1964/296"⟩, ⟨36, "DU/2001/733"⟩, ⟨37, "DU/2001/27"⟩, ⟨37, "DU/1994/388"⟩, ⟨46, "DU/1964/296"⟩, ⟨47, "DU/1964/296"⟩, ⟨49, "DU/1964/296"⟩, ⟨70, "DU/1964/296"⟩, ⟨95, "DU/1974/141"⟩, ⟨99, "DU/1981/122"⟩, ⟨113, "DU/1982/210"⟩, ⟨114, "DU/1982/230"⟩, ⟨115, "DU/1984/24"⟩, ⟨129, "DU/1989/92"⟩, ⟨130, "DU/1989/163"⟩, ⟨132, "DU/1989/194"⟩, ⟨133, "DU/1989/195"⟩, ⟨135, "DU/1990/89"⟩, ⟨154, "DU/1990/462"⟩, ⟨158, "DU/1991/31"⟩, ⟨159, "DU/1991/179"⟩, ⟨160, "DU/1991/335"⟩, ⟨167, "DU/1991/350"⟩, ⟨168, "DU/1991/351"⟩, ⟨170, "DU/1991/444"⟩, ⟨176, "DU/1992/86"⟩, ⟨183, "DU/1993/34"⟩, ⟨190, "DU/1994/163"⟩, ⟨192, "DU/1994/398"⟩, ⟨193, "DU/1994/473"⟩, ⟨194, "DU/1994/600"⟩, ⟨213, "DU/1995/59"⟩, ⟨214, "DU/1995/60"⟩, ⟨221, "DU/1996/55"⟩, ⟨240, "DU/1996/3"⟩, ⟨241, "DU/1996/56"⟩, ⟨242, "DU/1996/42"⟩, ⟨247, "DU/1996/350"⟩, ⟨250, "DU/1996/406"⟩, ⟨252, "DU/1996/561"⟩, ⟨253, "DU/1996/622"⟩, ⟨254, "DU/1997/43"⟩, ⟨255, "DU/1997/44"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨75, "DU/1965/102"⟩, ⟨80, "DU/1970/134"⟩, ⟨84, "DU/1972/272"⟩, ⟨96, "DU/1974/157"⟩, ⟨98, "DU/1980/111"⟩, ⟨105, "DU/1982/146"⟩, ⟨116, "DU/1985/170"⟩, ⟨117, "DU/1986/202"⟩, ⟨118, "DU/1988/324"⟩, ⟨127, "DU/1989/21"⟩, ⟨128, "DU/1989/22"⟩, ⟨131, "DU/1989/175"⟩, ⟨134, "DU/1989/434"⟩, ⟨136, "DU/1990/88"⟩, ⟨148, "DU/1990/223"⟩, ⟨149, "DU/1990/344"⟩, ⟨152, "DU/1990/385"⟩, ⟨153, "DU/1990/398"⟩, ⟨156, "DU/1991/18"⟩, ⟨157, "DU/1991/28"⟩, ⟨169, "DU/1991/442"⟩, ⟨171, "DU/1991/452"⟩, ⟨177, "DU/1992/341"⟩, ⟨178, "DU/1992/498"⟩, ⟨184, "DU/1993/248"⟩, ⟨185, "DU/1993/250"⟩, ⟨186, "DU/1993/251"⟩, ⟨187, "DU/1993/205"⟩, ⟨188, "DU/1993/584"⟩, ⟨189, "DU/1993/600"⟩, ⟨191, "DU/1994/369"⟩, ⟨205, "DU/1995/1"⟩, ⟨209, "DU/1995/2"⟩, ⟨215, "DU/1995/474"⟩, ⟨218, "DU/1995/446"⟩, ⟨222, "DU/1995/724"⟩, ⟨245, "DU/1996/113"⟩, ⟨246, "DU/1996/352"⟩, ⟨248, "DU/1996/404"⟩, ⟨249, "DU/1996/405"⟩, ⟨251, "DU/1996/489"⟩, ⟨256, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_770
