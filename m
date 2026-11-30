Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079908;
	b=PSoKTha70M6zJeDldt+w3o+OT5Wv+r/lfI0WK5AN+GdbBJmnm21LvPkViL1QIoxcmgg1
	 z2OFur3vfMRiHBjIsEbk9lN4dgGkbRwsiojrojIs55kf5hsTDYMSuwP2GvCcE1eBD+FuW
	 BuTOLYWcsKSrubIHjcAhfMBBZDzJVkbojhwVyhAYDVFmAjwGnCR98M2b4Jko0Cqy2N3Dt
	 UhBwJh/MRAOL8x6iO+2T8hxJMQGrAZTUAkK6P+eOZj20MPl9rwh/bmhWyNHLz/x7A3mlU
	 ur0FQ4TRZRa82hE0sxVAt5PzAo8+8KN5M3x6M2FOQwCcICAg+uRNn65F6wdgMR2k4Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079908;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MIME-Autoconverted;
	bh=jFrpCOdMnVRjmKbVrt0NjDWczh67gD7kMeNcODFUrok=;
	b=yIW2DQPCyEGJnXcDwtuMxzj0dWjZ4m536mPbWv1G0vxrflHCbR4+CxkRPyNy5OsanQ1c
	 5UBFBdoKly8UB6bHHA0NUuAU8PBXijWMUukqneQwlSqMlG48iypDBn2bXaNFt6coh77R/
	 y+l+TeiMLpTKbtI75SNBP4s7lbRvQOx7aWAxvSG/67gmEpLIHnJuiUECWfZFLQIM63lPT
	 WCEfKWGzjwep0NRdjw2mNpgSqPXC/BpFTRBhz0pVC8vdSXKYgFCrUeCnS9qnuj0Pms8jQ
	 XxIBe1M7wyyWARTDEJ5brvLmHSJswT+nc9MYfxO7NoEwB0NnnV6+8/FAuppWl2cBiIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=D0OK43GP;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=gbU3zGe6;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2B0606A32C
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 23:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2B0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=D0OK43GP;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=gbU3zGe6
DKIM-Signature: a=rsa-sha256; b=D0OK43GPPZso1uVBWHWN1XMxbC325/bXnNg0slGQ3pzsGNrn11FzMmYiiYsiy4FHq+JaAfaJZYGMmUVsRHu4ybzlnUFkguBNfnhEtuNziPXBSEVpQGNCBUzTYmbUdKfeQ0nfbkcn2L4uDxhsrRfjzE9SlwK9fIXaKhPdJ94FJg8JoXUuj/FlAjARD8zbZYKLW0ZdWtM8bYhtXktCC6CRlqsDcwQtIxTqCCeH1/GZ9pDQloOnUUp0c4/laYCP6vBiZHwPF28hbSDvpmGuox2HdDlgl1Dh99fmdlCkePDSZtHghrhCtHRaDDJU1HvZOWMpFRQvOC+BHeJ9wrr52gVCiA==; s=purelymail3; d=atomlin.com; v=1; bh=m3bNNMMPp64Jn1MrUxsXrsh/Bkqxc5y3GT4IBto/hbE=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=gbU3zGe63C1UZBISXP3UzD+AwExH7s5AMKRqrDWKEJIYKu7R5OGhYhagcDHxANedrY67QlV+/grO7dsb0D94sxID0I9PgcUBbVt6x9X/akcg2Q0B0ZBJK5cwcYQD2EipfZF3seGZoHeDYwbCiDAxsEJcQV5s6Ff3tiQKyQrc1ROznsKDhvG5wwTCoFHDwW0Z6Z3n2bIkIZ0MXWq8Y5cADAwyNRpgJ3kzOBdA+v8RdlnE5Qzl4cmmnNSty+IEjQOvi5BDHIADltxzjeev4GX3fcECjCry1TLFdE9mc9+Hfdt6FVWYTFDiOD9t53aoXS0nkxPOa9w/qDmSjEEhfaMDWQ==; s=purelymail3; d=purelymail.com; v=1; bh=m3bNNMMPp64Jn1MrUxsXrsh/Bkqxc5y3GT4IBto/hbE=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-scsi@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -487676788;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 30 Nov 2026 23:03:45 +0000 (UTC)
From: Aaron Tomlin <atomlin@atomlin.com>
To: axboe@kernel.dk,
	tglx@kernel.org,
	aacraid@microsemi.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	frederic@kernel.org,
	bigeasy@linutronix.de,
	gmaglione@redhat.com,
	vgoyal@redhat.com,
	stefanha@redhat.com,
	miklos@szeredi.hu
Cc: atomlin@atomlin.com,
	dwagner@suse.de,
	eperezma@redhat.com,
	tom.leiming@gmail.com,
	ionut.nechita@windriver.com,
	corbet@lwn.net,
	vincent.guittot@linaro.org,
	mingo@redhat.com,
	peterz@infradead.org,
	radu@rendec.net,
	akpm@linux-foundation.org,
	steve@abita.co,
	sean@ashe.io,
	chjohnst@gmail.com,
	neelx@suse.com,
	mproche@gmail.com,
	nick.lange@gmail.com,
	marco.crivellari@suse.com,
	rishil1999@outlook.com,
	linux-doc@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v18 8/9] docs: update isolcpus=managed_irq documentation
Date: Mon, 30 Nov 2026 18:03:39 -0500
Message-ID: <20261130230343.377682-3-atomlin@atomlin.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130212830.373057-1-atomlin@atomlin.com>
References: <20261130212830.373057-1-atomlin@atomlin.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail

From: Daniel Wagner <wagi@kernel.org>

The managed_irq flag now strictly restricts multiqueue hardware queue
allocation and managed interrupt affinity to housekeeping CPUs rather than
relying on best-effort post-allocation steering. Update its description
across the kernel command-line parameters, core housekeeping guide,
managed interrupt guide, and CPU isolation documentation accordingly.

Signed-off-by: Daniel Wagner <wagi@kernel.org>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Acked-by: Frederic Weisbecker <frederic@kernel.org>
Acked-by: Marco Crivellari <marco.crivellari@suse.com>
Co-developed-by: Aaron Tomlin <atomlin@atomlin.com>
Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>
---
 Documentation/admin-guide/cpu-isolation.rst   |  3 +-
 .../admin-guide/kernel-parameters.txt         | 56 +++++++++++--------
 Documentation/core-api/housekeeping.rst       |  5 +-
 Documentation/core-api/irq/managed_irq.rst    | 56 +++++++++----------
 4 files changed, 67 insertions(+), 53 deletions(-)

diff --git a/Documentation/admin-guide/cpu-isolation.rst b/Documentation/ad=
min-guide/cpu-isolation.rst
index b9f13a928673..76762f5f7678 100644
--- a/Documentation/admin-guide/cpu-isolation.rst
+++ b/Documentation/admin-guide/cpu-isolation.rst
@@ -131,7 +131,8 @@ Interfaces
 - The "irqaffinity=3D" kernel boot parameter for a default setting.
=20
 - The "managed_irq" flag in the "isolcpus=3D" kernel boot parameter
-  tries a best effort affinity override for managed IRQs.
+  restricts multiqueue hardware queue allocation and managed IRQ
+  affinity to housekeeping CPUs.
=20
 Full Dynticks (aka nohz_full)
 -----------------------------
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentatio=
n/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..5f62ee5ddaf1 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -2815,28 +2815,40 @@ Kernel parameters
 =09=09=09  "number of CPUs in system - 1".
=20
 =09=09=09managed_irq
-
-=09=09=09  Isolate from being targeted by managed interrupts
-=09=09=09  which have an interrupt mask containing isolated
-=09=09=09  CPUs. The affinity of managed interrupts is
-=09=09=09  handled by the kernel and cannot be changed via
-=09=09=09  the /proc/irq/* interfaces.
-
-=09=09=09  This isolation is best effort and only effective
-=09=09=09  if the automatically assigned interrupt mask of a
-=09=09=09  device queue contains isolated and housekeeping
-=09=09=09  CPUs. If housekeeping CPUs are online then such
-=09=09=09  interrupts are directed to the housekeeping CPU
-=09=09=09  so that IO submitted on the housekeeping CPU
-=09=09=09  cannot disturb the isolated CPU.
-
-=09=09=09  If a queue's affinity mask contains only isolated
-=09=09=09  CPUs then this parameter has no effect on the
-=09=09=09  interrupt routing decision, though interrupts are
-=09=09=09  only delivered when tasks running on those
-=09=09=09  isolated CPUs submit IO. IO submitted on
-=09=09=09  housekeeping CPUs has no influence on those
-=09=09=09  queues.
+=09=09=09  Strictly restrict multiqueue hardware queue
+=09=09=09  allocation and managed interrupt affinity to
+=09=09=09  housekeeping CPUs. The affinity of managed
+=09=09=09  interrupts is handled by the kernel and cannot
+=09=09=09  be changed via the /proc/irq/* interfaces.
+=09=09=09  Managed interrupts and multiqueue block device
+=09=09=09  queues are never created for or mapped to
+=09=09=09  isolated CPUs.
+
+=09=09=09  In the block layer (blk-mq), device queue allocation
+=09=09=09  and CPU-to-queue mappings are restricted to
+=09=09=09  housekeeping CPUs. For devices using managed
+=09=09=09  interrupts, hardware completion interrupts are routed
+=09=09=09  exclusively to housekeeping cores, shielding isolated
+=09=09=09  CPUs from I/O interruptions even if they initiated the
+=09=09=09  request.
+
+=09=09=09  Note: Using managed_irq restricts the number of
+=09=09=09  allocated hardware queues to match the number of
+=09=09=09  housekeeping CPUs for single-set drivers. This
+=09=09=09  prevents MSI-X vector exhaustion and forces isolated
+=09=09=09  CPUs to share submission queues.
+
+=09=09=09  Note: Offlining housekeeping CPUs which serve
+=09=09=09  isolated CPUs will fail. The isolated CPUs must
+=09=09=09  be offlined before offlining the housekeeping
+=09=09=09  CPUs, and at least one serving housekeeping CPU
+=09=09=09  must be brought back online before onlining
+=09=09=09  those isolated CPUs again.
+
+=09=09=09  Note: When I/O is submitted by an application on
+=09=09=09  an isolated CPU, the hardware completion
+=09=09=09  interrupt is handled entirely by a housekeeping
+=09=09=09  CPU.
=20
 =09=09=09The format of <cpu-list> is described above.
=20
diff --git a/Documentation/core-api/housekeeping.rst b/Documentation/core-a=
pi/housekeeping.rst
index 71ba5d86f249..b148d8d38d52 100644
--- a/Documentation/core-api/housekeeping.rst
+++ b/Documentation/core-api/housekeeping.rst
@@ -36,8 +36,9 @@ by the ``enum hk_type type``:
 =09parameters. This includes remote scheduler tick, vmstat and lockup
 =09watchdog.
=20
-3.=09HK_TYPE_MANAGED_IRQ matches the IRQ handlers moved away by managed
-=09IRQ isolation performed through ``isolcpus=3Dmanaged_irq``.
+3.=09HK_TYPE_MANAGED_IRQ matches the multiqueue block devices and
+=09managed IRQs strictly restricted to housekeeping CPUs through
+=09``isolcpus=3Dmanaged_irq``.
=20
 4.=09HK_TYPE_DOMAIN_BOOT matches the work moved away by scheduler domain
 =09isolation performed through ``isolcpus=3Ddomain`` only. It is similar
diff --git a/Documentation/core-api/irq/managed_irq.rst b/Documentation/cor=
e-api/irq/managed_irq.rst
index 05e295f3c289..a9781446fba1 100644
--- a/Documentation/core-api/irq/managed_irq.rst
+++ b/Documentation/core-api/irq/managed_irq.rst
@@ -51,20 +51,20 @@ Isolated CPUs
=20
 The affinity of managed interrupts is handled entirely in the kernel and c=
annot
 be modified from user space through the /proc interfaces. The managed_irq
-sub=E2=80=91parameter of the isolcpus boot option specifies a CPU mask tha=
t managed
-interrupts should attempt to avoid. This isolation is best=E2=80=91effort =
and only
-applies if the automatically assigned interrupt mask also contains online =
CPUs
-outside the avoided mask. If the requested mask contains only isolated CPU=
s,
-the setting has no effect.
+sub-parameter of the isolcpus boot option restricts multiqueue block devic=
e
+queue allocation and managed interrupt affinity strictly to housekeeping C=
PUs
+(the CPUs outside the specified isolated mask).
=20
-CPUs listed in the avoided mask remain part of the interrupt=E2=80=99s aff=
inity mask.
-This means that if all non=E2=80=91isolated CPUs go offline while isolated=
 CPUs remain
-online, the interrupt will be assigned to one of the isolated CPUs.
+Isolated CPUs are excluded when computing the managed interrupt affinity m=
asks
+and vector limits. In the block layer (blk-mq), isolated CPUs share hardwa=
re
+queues owned by housekeeping CPUs so that completion interrupts never targ=
et
+isolated cores, and offlining the last housekeeping CPU serving an active
+isolated CPU is rejected.
=20
 The following examples assume a system with 8 CPUs.
=20
 - A QEMU instance is booted with "-device virtio-scsi-pci".
-  The MSI=E2=80=91X device exposes 11 interrupts: 3 "management" interrupt=
s and 8
+  The MSI-X device exposes 11 interrupts: 3 "management" interrupts and 8
   "queue" interrupts. The driver requests the 8 queue interrupts, each of =
which
   is affine to exactly one CPU. If that CPU goes offline, the interrupt is=
 shut
   down.
@@ -84,33 +84,33 @@ The following examples assume a system with 8 CPUs.
   (/sys/kernel/debug/irq/irqs/48). The dstate field will include
   IRQD_IRQ_DISABLED, IRQD_IRQ_MASKED and IRQD_MANAGED_SHUTDOWN.
=20
+- If the same "-device virtio-scsi-pci" instance is booted with
+  "isolcpus=3Dmanaged_irq,2-7", queue and vector allocation is restricted =
to the
+  two housekeeping CPUs (0 and 1). Only 2 queue interrupts are allocated,
+  affine strictly to CPU0 and CPU1, while isolated CPUs 2-7 share those tw=
o
+  submission queues.
+
 - A QEMU instance is booted with "-device virtio-scsi-pci,num_queues=3D2"
   and the kernel command line includes:
   "irqaffinity=3D0,1 isolcpus=3Ddomain,2-7 isolcpus=3Dmanaged_irq,1-3,5-7"=
.
-  The MSI=E2=80=91X device exposes 5 interrupts: 3 management interrupts a=
nd 2 queue
+  The MSI-X device exposes 5 interrupts: 3 management interrupts and 2 que=
ue
   interrupts. The management interrupts follow the irqaffinity=3D setting.=
 The
-  queue interrupts are spread across available CPUs::
+  queue interrupts are spread strictly across the housekeeping CPUs (0 and=
 4)::
=20
     /proc/irq/47/effective_affinity_list:0
-    /proc/irq/47/smp_affinity_list:0-3
+    /proc/irq/47/smp_affinity_list:0
     /proc/irq/48/effective_affinity_list:4
-    /proc/irq/48/smp_affinity_list:4-7
-
-  The two queue interrupts are evenly distributed. Interrupt 48 is placed =
on CPU4
-  because the managed_irq mask avoids CPUs 5=E2=80=937 when possible.
+    /proc/irq/48/smp_affinity_list:4
=20
   Replacing the managed_irq argument with "isolcpus=3Dmanaged_irq,1-3,4-5,=
7"
-  results in::
+  leaves CPUs 0 and 6 as housekeeping CPUs, resulting in::
=20
     /proc/irq/48/effective_affinity_list:6
-    /proc/irq/48/smp_affinity_list:4-7
-
-  Interrupt 48 is now served on CPU6 because the system avoids CPUs 4, 5 a=
nd
-  7. If CPU6 is taken offline, the interrupt migrates to one of the "isola=
ted"
-  CPUs::
-
-    /proc/irq/48/effective_affinity_list:7
-    /proc/irq/48/smp_affinity_list:4-7
-
-  The interrupt is shut down once all CPUs listed in its smp_affinity mask=
 are
-  offline.
+    /proc/irq/48/smp_affinity_list:6
+
+  While any isolated CPU mapped to CPU6's block hardware queue remains onl=
ine,
+  attempting to take CPU6 offline fails with -EINVAL. Once those dependent
+  isolated CPUs are taken offline first, taking CPU6 offline shuts the
+  interrupt down rather than migrating it onto an isolated CPU, and bringi=
ng
+  any of those isolated CPUs back online requires CPU6 to be brought onlin=
e
+  first.
--=20
2.55.0

