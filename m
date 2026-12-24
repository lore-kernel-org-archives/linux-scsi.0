Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108365;
	b=NOe8HV/fnB7dD1c1MtDwJQ/QwQT7b0KGgssnPSEBjn91aphj2gRTQrPJ54cN6q7HWpH9
	 gHOkEYkZM4gBj77vxk3Uu+WtPo55IZ/8ifaR+MjfftJrrW1gfInAtd03uwCmo+1MoCmK2
	 q2EZaMhyhtPZrxGKDai4Rt86ZrCAdgGIRDoRCxUgebx3+S/kJ0UFMr2N1R7byeDv/+2Vb
	 MpLfL9lJAQIHfSIPc7jFpPy5/Lr0y46Lc75TSqgH/VDyeH9xtKGQvPDCePmBKjeQua1C3
	 fbl5cGG+p0FttS6Z+4mLIXpD96ESTLyOOaXIN1zXiYAQ5ujPELaBtoCF1u7xBMsj0Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108365;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=0rPWICTAGrHyYZEn4AX/zeUW6lP+sFg5DJ01z0fFans=;
	b=bImSWTK+Nod0gWbvsIodjI7hxwXPC/k5ucZUInpoa7rdfwn0YOyb1RT7K4HFcSpYrL4e
	 szH1k9+ufqgVl94QmiLkLJQ+JKuzoYZBKlVXpP8y3yCXg5iAulVjILY6XvVJLYib7PKNw
	 VMutvMnQ7yVFCFsfUYzZW1uxrih/CMxfu/diEAOZwcP1ca84P/q3Hz2XlAjUKBYuvEh6+
	 eJKXa8vGcWZ5IWoYYuTTUqaHtunRmHfVTxyE20Qoe0z6ZatrhbW/hcmmzdCUuY+97pXJI
	 IDOm49QxSUGEr32iD4nh9nD7yWYM25zivJATpuUeao0M9M68ULNHdVGZ5o83EMH2z6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfqmcOnC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4182B606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 10:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfqmcOnC
Received: by smtp.kernel.org (Postfix) with ESMTPS id CAAAD1F000DA
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 10:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108364;
	bh=0rPWICTAGrHyYZEn4AX/zeUW6lP+sFg5DJ01z0fFans=;
	h=From:To:Subject:Date;
	b=NfqmcOnC9i+wz01Pdb1EpQtf/hoRpV0qr8ANX8rjnUgLM1tkFZ1fdrxRTj/RLHJAw
	 stawlrTSpdMplibGx3xuLyhI+RTiXfL0Nb86R5gj3/dyJ56ryhEwTjFww77tMinvfx
	 sEYwDvIOmjGEkWk8/InDRTCFgmz1g7jwAt5gABbD0pFslL3zDhthXzZcuQOtapxQev
	 qcx2GGydx1BwF8BdW88csM5wyRrIgRuH9Pk/Edm1W3+tzE7HHRqX8wAdJISVNuQqAr
	 hhj7Huq5OUfOS6efQzWTqIKjp9OKYiGkDsgefp03rAg9YxEpIJZqzmXR7hXilwmkeD
	 MaGYYIgS4MYAA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id C526D240069E; Thu, 24 Dec 2026 10:32:44 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-scsi@vger.kernel.org
Subject: [Bug 222477] New: Virtio SCSI disk names swap on warm reboot and
 cause a root-mount panic on Nutanix AHV
Date: Thu, 24 Dec 2026 10:32:44 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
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
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression
Message-ID: <bug-222477-11613@https.bugzilla.kernel.org/>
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

            Bug ID: 222477
           Summary: Virtio SCSI disk names swap on warm reboot and cause a
                    root-mount panic on Nutanix AHV
           Product: IO/Storage
           Version: 2.5
          Hardware: Other
                OS: Linux
            Status: NEW
          Severity: high
          Priority: P3
         Component: SCSI
          Assignee: linux-scsi@vger.kernel.org
          Reporter: vivekanand.devworks@gmail.com
        Regression: No

I observed a root-mount panic during repeated warm reboots of x86-64
Nutanix AHV guests using Virtio SCSI. The failure was
rare on a 7.2.10-based kernel and occurred much more frequently on a
7.3.6-based kernel. The reboot number at which it failed varied.

Failure

The system disk is at SCSI address 0:0:0:0 and the data disk is at
0:0:1:0. On a failed boot with root=3D/dev/sda6, the data disk received
sda and exposed only sda1 and sda2. The system disk received sdb, so
the intended root partition was present as sdb6.

Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(8=
,6)

In a separate instrumented boot, the system disk reached the async
probe submission point first. The data disk's worker ran first and
claimed sda. That boot used PARTUUID and mounted root from sdb6.

Tests performed

1. Nutanix AHV - changed the probe policy in drivers/scsi/sd.c from
   PROBE_PREFER_ASYNCHRONOUS to PROBE_FORCE_SYNCHRONOUS. Two guests
   completed 160 warm reboots with zero observed disk swaps or panics.
   One completed 100 reboots with root=3D/dev/sda5, and the other
   completed 60 with root=3D/dev/sda6.

2. VMware - Two guests running a 7.3.6-based build completed 150 warm
   reboots with no observed panic. The system disk remained sda
   throughout.

Questions

Are there known changes between Linux 7.2.10 and 7.3.6 that could make the
asynchronous sd workers run out of submission order more often?
Which tracepoints would help isolate the timing difference on the
same AHV guest?

Related links
https://lkml.iu.edu/2312.0/06531.html
https://lkml.iu.edu/hypermail/linux/kernel/2312.0/06637.html

--=20
You are receiving this mail because:
You are the assignee for the bug.=
