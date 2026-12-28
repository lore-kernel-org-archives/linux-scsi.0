Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437438;
	b=gS5TR1siDEEV97AAQc9IglphgLDiS4iATPc9x49r/vnH16mOQrEqZeNr3Gi9kMQ5djwm
	 xhZvWZjPp8cJQqerHHUxf2+Bp6QorVSZLsB4IXpqG5wuWSWl2TdPRUFJ2vovm2k30nkMu
	 jRU+eIJOdQ+QMiwNpE62P4xPdr5yHOwaihu/OQjRWk292iC+8ljNEbOgNAw5p6makI00n
	 qqt4/MaWOI59s2BzzcfbCTmqN53y+blO9SyDR2pGvAqU2kJvrslfFPfBjqB+W3dGjlC+T
	 r00FbGnT3l7jSirsrNR4OHPIzRR/JRr3/nEmb8ZA/7zb+abBKWm2cpSTsdCr3E0FtRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437438;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=G74oYAGU+zpb/NHIe2ZIaJtpI3VMjbmJxm9A8985XgI=;
	b=y0/pGx3cbK3p7VssPCn49exOc41xcDYHEOPEgEFse/VArZZ+mnHx+yfhIU+m3OGauvns
	 7LGrHXndq+Iwsr2qXJxSLieeMHNJKUnX2xIK58TORNiaNj3mKOn/4WZDY0N69i8LzBh2s
	 YPrFiEcmM6S4lFYLT6b4KjkwtxA1F3tMoGLTta+rY5A4MjnrIc0VSiRzDojj+6a1gRpzw
	 IjV50f+F4FA5ouOd0uPlC8Ry6eyJnt2XURU8XGWfa3m6fJy1p6x1bY/9bdSdeqMvSHJQo
	 2RlbUDn3PboIIPQnn/26bnqhNTWwRPy6Ydi5V52mie44rcfwe68ILTqT+2kT4ywTm4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOINw9QH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18BE6606A31F
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 05:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOINw9QH
Received: by smtp.kernel.org (Postfix) with ESMTPS id E92D51F008B3
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 05:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798437437;
	bh=G74oYAGU+zpb/NHIe2ZIaJtpI3VMjbmJxm9A8985XgI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=QOINw9QHmv36YCDcgD5ZtSDkCUpSMGg/Og10+X94QHg2JJVZ7AoM1fAiWRIOE8fx+
	 V7FgP69ROli2emkmav9hnnP8vFbr38m/CtAOjSxvcRkCqR7pGgCDoFx/0XS3fyT995
	 b0Rpa3bb1nEui9K25ks+i2qklCe6socBNE01GOEbD/SJaYc9SoylKgSRoD0SS9cfgL
	 DVzroU/MiTzbIQF1DtgTLOrUS5BH3Xwckg/sGNuoNL+2e+oOao0+ndPtfBC2jOqnxg
	 X3dx7QSkCOXyvQdlOKnxA0gchhw4cWtsTme2ZAowN7WmRX+64XJlTW3Tbbw3r6Wzvk
	 dU8IWUkuw9Q1w==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id E3AB624006A1; Mon, 28 Dec 2026 05:57:17 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-scsi@vger.kernel.org
Subject: [Bug 222477] Virtio SCSI disk names swap on warm reboot and cause a
 root-mount panic on Nutanix AHV
Date: Mon, 28 Dec 2026 05:57:17 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: IO/Storage
X-Bugzilla-Component: SCSI
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: high
X-Bugzilla-Who: vivekanand.devworks@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-scsi@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222477-11613-EC4j4FZA8h@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222477-11613@https.bugzilla.kernel.org/>
References: <bug-222477-11613@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222477

--- Comment #2 from Vivek Anand (vivekanand.devworks@gmail.com) ---
Hi Bart,

Thanks for the detailed explanation. Both 7.2.10 based and 7.3.6 based buil=
ds
have CONFIG_SCSI_SCAN_ASYNC disabled. I have verified the effective setting=
 on
a running 7.3.6 Nutanix AHV guest:

$ uname -r
7.3.6
$ zcat /proc/config.gz | grep CONFIG_SCSI_SCAN_ASYNC
# CONFIG_SCSI_SCAN_ASYNC is not set
$ cat /sys/module/scsi_mod/parameters/scan
sync

There is no scsi_mod.scan override on the kernel command line.
The boot log shows:

[    0.385841] scsi host0: Virtio SCSI HBA
[    0.425290] sd 0:0:2:0: [sdc] Attached SCSI disk
[    0.425527] sd 0:0:0:0: [sda] Attached SCSI disk
[    0.427473] sd 0:0:1:0: [sdb] Attached SCSI disk

In a separate instrumented AHV boot, both disks were already discovered whe=
n sd
registered. The system disk reached the hook just before async submission
first, but the data disk entered __driver_attach_async_helper first and cla=
imed
sda.

Does your explanation still apply when host scanning is synchronous and sd
attaches asynchronously to already-discovered disks? Since
CONFIG_SCSI_SCAN_ASYNC is disabled in both builds, are there changes between
7.2.10 and 7.3.6 that could explain why we observed swaps more often on 7.3=
.6
in our AHV tests?

Thanks.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
