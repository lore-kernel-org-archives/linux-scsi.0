Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.26.114.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590892;
	b=5h3mIVDOnaUzapGUCScN3D+9RRZqGlT9N7rMAi6ktaDv377SuKTK0nuZ9T0DY1+NhF7P
	 5jSNY9ZvGYRnCoq4/o/lb3o2e0oOK7SofT34VeG7lArr0thtRmY/gRebxOeM1TkJjcurN
	 3M1VMuetknsbqQTO/Ws4qf4xhrWgCIC9G6CZOWzr1WQ4RiXmdC7z51QW0bW9jpardx8AR
	 I1lm3wlKKpIFinU2rfOdaKRfftU5+a/oH62anuszoPQV1fRpk0R+DXijIa6WGlrb9MCJC
	 kn10x4Xcj5VsHAaoyGv056w6VC0F6EKiIHP5aOU9hvfJFzGOixdpqHuuno35LZeov/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590892;
	h=DMARC-Filter:DKIM-Signature:X-Footer:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=9bERDprbTG/twHjRL7fBNK9bWUUwwEOYAxhUuTYZcc0=;
	b=1F1i2xuWnfLSWKiTPzIjKi/ssUCUXKeIK/xUCR7zd4tIG6JrfhjsuTCWsXTydHEOtOsd
	 1sWxsic+nALlcGKQ7/mbxLxKlaRsBqFCSRTTjyals83TtfwD4ODzFrI+r+6SBMOGVx7q5
	 ITfxxfscA+DIwsBPPyN03o5e1U5j6WcCwKMbHDs3t5uHOq7P3NAZr3ITE2WWjt8VRM7Di
	 gxakDkcbbYZmgb9ahshqD8WCqLsg0gc4k4M39cexyJXWHss9fPjkl4cplUBEwSbpW0hi1
	 5BdXM2nc6SLuDSS7JmHJNMvHczWE7t1cGAjCXJOalhyd/9vGKPlO7wZDjzzGBnxlEVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ellerhold.de;
	spf=pass smtp.mailfrom=ellerhold.de;
	dkim=pass header.d=ellerhold.de header.i=@ellerhold.de header.a=rsa-sha256 header.s=mail header.b="SiT0d0B/";
	arc=none smtp.remote-ip=91.26.114.133
Received: from mail.ellerhold.de (mail.ellerhold.de [91.26.114.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81107606A32E
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 10:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81107606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ellerhold.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ellerhold.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ellerhold.de header.i=@ellerhold.de header.a=rsa-sha256 header.s=mail header.b=SiT0d0B/
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=ellerhold.de; s=mail;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding;
	bh=9bERDprbTG/twHjRL7fBNK9bWUUwwEOYAxhUuTYZcc0=;
	b=SiT0d0B/3oFsfwkjj1H/Vi0RYTSUOCEsZtUs9/EFANTa9OzwKsaIRXxTXQD7Ocr3JvQonP3eOZpgf
	 yNpKD3lsQtUKNSVhnUGq1FAqeJrXK2rvZp/FsKxMzXYJIgAKUuTm022aBWLV1wzfhQyHN4MKlZLwF3
	 gzjVmAqkKkTixF/NWfySR4OWkdysSqlOBUIPvNCTnAZEqmh5CeYweHqUJxowah2X0eVZOQDZtSb2Yk
	 MjALkYdqliKVnZP2cuP3Cs6WPYM6jOSq/l+zUW4ENc/ppPGur3XXT26y9oWwjp2K8T6eWlZOEbUE/t
	 e3ATALygT5iaeUknDDMKmLsYCz3bmAg==
X-Footer: ZWxsZXJob2xkLmRl
Received: from localhost ([127.0.0.1])
	by mail.ellerhold.de with ESMTPSA
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits));
	Fri, 18 Dec 2026 11:47:59 +0100
Message-ID: <1bdf5aff-a267-4ae0-9c71-40691636960d@ellerhold.de>
Date: Fri, 18 Dec 2026 11:47:58 +0100
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: linux-scsi@vger.kernel.org
Cc: martin.petersen@oracle.com
From: =?UTF-8?Q?Matthias_K=C3=BChne_=7C_Ellerhold_Aktiengesellschaft?=
 <matthias.kuehne@ellerhold.de>
Subject: Dell PowerVault ME4: WRITE SAME(16) with UNMAP on a partial unmap,
 granule completes GOOD but leaves stale data (LBPRZ=1)
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello=2C

a Dell PowerVault ME4024 =28firmware GT280R014-01=2C the latest ME4 release=
=29
silently ignores WRITE SAME=2816=29 with the UNMAP bit set when the range=

does not cover a whole unmap granule=3A the command completes with GOOD
status=2C but the blocks are neither deallocated nor written=2C and reading=

them back returns the old data=2E Because the device reports LBPRZ=3D1=2C s=
d
uses exactly this command for REQ=5FOP=5FWRITE=5FZEROES =28SD=5FZERO=5FWS16=
=5FUNMAP=29=2C
so BLKZEROOUT and fallocate=28PUNCH=5FHOLE=29 on such a LUN can leave stale=

data behind=2E

Device =28thin-provisioned =22virtual=22 pool=2C SAS=2C multipath/ALUA=29=
=3A

 =C2=A0 Vendor identification=3A DellEMC
 =C2=A0 Product identification=3A ME4
 =C2=A0 Product revision level=3A G280

 =C2=A0 Block limits VPD page=3A
 =C2=A0 =C2=A0 Write same non-zero =28WSNZ=29=3A 0
 =C2=A0 =C2=A0 Maximum transfer length=3A 0xffff
 =C2=A0 =C2=A0 Optimal transfer length=3A 0x800
 =C2=A0 =C2=A0 Maximum unmap LBA count=3A 0x200000
 =C2=A0 =C2=A0 Maximum unmap block descriptor count=3A 0x1
 =C2=A0 =C2=A0 Optimal unmap granularity=3A 0x10000
 =C2=A0 =C2=A0 Unmap granularity alignment valid=3A true
 =C2=A0 =C2=A0 Unmap granularity alignment=3A 0x0
 =C2=A0 =C2=A0 Maximum write same length=3A 0x10000

 =C2=A0 Logical block provisioning VPD page=3A
 =C2=A0 =C2=A0 LBPU=3D1 LBPWS=3D1 LBPWS10=3D0 LBPRZ=3D0x1 ANC=5FSUP=3D0 DP=
=3D1
 =C2=A0 =C2=A0 Provisioning type=3A thin provisioned

 =C2=A0 READ CAPACITY=2816=29=3A lbpme=3D1=2C lbprz=3D1=2C logical block 51=
2 bytes=2C
 =C2=A0 =C2=A0 physical block 4096 bytes

So the unmap granule is 65536 blocks =2832 MiB=29=2E

Reproducer via SG=5FIO on the active path=2C bypassing the block layer=2E T=
he
test range is a 128 MiB linear LV starting at LBA S=3D65536 =28granule
aligned=29=2C filled with random data first=2E =22nonzero=22 is the number=
 of
non-zero bytes read back with O=5FDIRECT through the LV=3A

 =C2=A0 =23 2048 blocks =281 MiB=29 inside a granule
 =C2=A0 sg=5Fwrite=5Fsame --16 --unmap --lba=3D=24=28=28S+10240=29=29 --num=
=3D2048 /dev/sdX
 =C2=A0 -=3E exit 0 =28GOOD=29=3B nonzero before 1044418=2C after 1044418=


 =C2=A0 =23 one whole=2C aligned granule =2865536 blocks=2C 32 MiB=29
 =C2=A0 sg=5Fwrite=5Fsame --16 --unmap --lba=3D=24=28=28S+65536=29=29 --num=
=3D65536 /dev/sdX
 =C2=A0 -=3E exit 0 =28GOOD=29=3B nonzero before 33423137=2C after 0

Plain UNMAP on a partial granule is fine =28nothing is deallocated=2C which=

SBC allows=29=2E The problem is WRITE SAME with the UNMAP bit=3A SBC requir=
es
the device to write the data-out buffer to every block it does not
deallocate=2C and the ME4 writes nothing=2E

Impact we saw with QEMU on shared LVM =28discard=3Don=29=3A guests reading=
 stale
data after zeroing =28ext4 =22bad block bitmap checksum=22=29=2C and foreig=
n data
in disk images after an offline copy =28qemu-img zeroes the target=29=2E
Other users reported the same symptoms with ME4/ME5 and HPE MSA=3A
 =C2=A0 https=3A//bugzilla=2Eproxmox=2Ecom/show=5Fbug=2Ecgi=3Fid=3D7983
 =C2=A0 https=3A//bugzilla=2Eproxmox=2Ecom/show=5Fbug=2Ecgi=3Fid=3D5754
We could only verify the ME4 ourselves=2E

A firmware fix is not to be expected=2C so for now we work around it from=

userspace on the block =22add=22 uevent=3A

 =C2=A0 echo writesame=5F16=5Funmap =3E /sys/class/scsi=5Fdisk/H=3AC=3AT=3A=
L/zeroing=5Fmode
 =C2=A0 echo 0 =3E /sys/class/scsi=5Fdisk/H=3AC=3AT=3AL/max=5Fwrite=5Fsame=
=5Fblocks
 =C2=A0 echo writesame =3E /sys/class/scsi=5Fdisk/H=3AC=3AT=3AL/zeroing=5Fm=
ode

Setting zeroing=5Fmode alone does not survive revalidation =28path change=
=2C
ALUA transition=2C rescan=29=2C since sd=5Fconfig=5Fwrite=5Fsame=28=29 reco=
mputes it=3B
max=5Fwrite=5Fsame=5Fblocks=3D0 sets no=5Fwrite=5Fsame=2C which sticks=2E T=
he order
matters=3A writing 0 while zeroing=5Fmode is =22writesame=22 returns EINVAL=
=2E
dm-multipath only picks up the new limit on table load=2C so this also has=

to run in the initramfs=2E It works=2C but it is fragile and turns off
WRITE SAME entirely=2E

Would a quirk for this be acceptable=2C and if so in which form=3F For
example a BLIST flag that keeps sd from using the UNMAP bit for zeroing
=28i=2Ee=2E ignore LBPRZ when choosing zeroing=5Fmode=29=2C matched on vend=
or
=22DellEMC=22=2C model =22ME4=22=2E We are happy to test patches on the har=
dware=2E

This was found on a distribution kernel =287=2E0=2Ex=29=2C but the reproduc=
er
bypasses the kernel=2C and sd=2Ec in mainline makes the same choice=2E

Full disclosure=3A I used Claude Opus 5=2E5 to help with debugging and with=

writing this report=2E All commands and outputs above were run and checked=

by me on the actual hardware=2E


Thanks=2C
Matthias K=C3=BChne=2E

--=20
Senior Webentwickler
Datenschutzbeauftragter

Ellerhold Aktiengesellschaft
Friedrich-List-Str=2E 4
01445 Radebeul

Telefon=3A +49 =280=29 351 83933-61
Web=3A www=2Eellerhold=2Ede
Facebook=3A www=2Efacebook=2Ecom/ellerhold=2Egruppe
Instagram=3A www=2Einstagram=2Ecom/ellerhold=2Egruppe
LinkedIn=3A www=2Elinkedin=2Ecom/company/ellerhold-gruppe

Amtsgericht Dresden / HRB 23769
Vorstand=3A Stephan Ellerhold=2C Maximilian Ellerhold
Vorsitzender des Aufsichtsrates=3A Frank Ellerhold



---
Diese E-Mail und Ihre Anlagen enthalten vertrauliche Mitteilungen=2E Sollte=
n Sie nicht der beabsichtigte Adressat sein=2C so bitten wir Sie um Mitteil=
ung und um sofortiges l=C3=B6schen dieser E-Mail und der Anlagen=2E

Unsere Hinweise zum Datenschutz finden Sie hier=3A https=3A//www=2Eellerhol=
d=2Ede/datenschutz/

This e-mail and its attachments are privileged and confidential=2E If you a=
re not the intended recipient=2C please notify us and immediately delete th=
is e-mail and its attachments=2E

You can find our privacy policy here=3A https=3A//www=2Eellerhold=2Ede/date=
nschutz/



