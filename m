Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112613;
	b=1JemH7yxp7KY/VlvDH6QrMTjiDbIuZ3kVSjoKiyn1pMLak1k09zCK+ALPwS9megvf/XG
	 X2eJFTrsf0OSJn09o4MPMKg1FjDTCYYUmYTK5ROBRnDqccfj+1N1VqGmy1j6jJv74qL1g
	 OahEyb93NNzK8/oHbKfsNgy4VOUVjy/1emtRcPhsma+L53ChtdvLSStVq/6E/I1mHQChy
	 uHbQm05O6QamhLkwQjWbvysTpBJAcD4ScsyYf5etiSzN6lrGQr9wXwFtNrJqrM3zsX6ZS
	 Iuqn1Ad5oqoZlQTKIoUbaG31OhBNAoOnesNCdBaZPKHFKgHRlqlkjCaYu+BuLcXbWXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112613;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=Stm48DSyjVrM8+bPFfnEdlgk0975wW4jiNiY+W+madI=;
	b=dve89p3sGzdmHx8AJvyqkW3KoSNJs80aNdSaU5kd4REFGPGamY6h8Q6/17RKyJVT7GnY
	 nKVsZT+QPkrTkPFSppQHBRWyyM0IPfN112EUuR1HGvTmDWLFmQDgUFUfP7bm9aQAgYT85
	 DxrW4qyVZEWajls8w1zZlLC8H5w3LVwAePJlW8CEvkIQ7pRcUX0liEofrzFhXlWe10baW
	 gdTN1NFgrWpXJ3OES1/Guo251n7Cr+IosUJ5A2v5nJkcb+npjI5FAHSbTGXHiPzt4+Mcf
	 mL+jTO96fNW+ATcPBqPeyc6KYNtnpSGJYBeYRATbROAB1YCLHRa4iWHM4epSalMFfvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDiYaHtD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E78606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 11:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDiYaHtD
Received: by smtp.kernel.org (Postfix) with ESMTPS id 3A3DA1F000DC
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 11:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112613;
	bh=Stm48DSyjVrM8+bPFfnEdlgk0975wW4jiNiY+W+madI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=EDiYaHtDbxzZSbYN+YD8GCYT/lywmemsd8+JmJe2F0NZjcJHUVmhkpqvjELvgEpVK
	 4rI5VmTo9KPVsu4o22vlYSg8PV0/vJ1IY6BZRE1AxSr9gpmVUVXLh+piyJ4q2517HH
	 cMp6o7oQ1Pwrgl+KT96zdseKNdeS5MQ9dj3YG48jnRo81cE7ZGsBarcDs3OZNtXuac
	 vYHHJtPEfcslloc5bEQCzLUYWWYnK6OaFiO64fJ5plq/oAkF9ABlNQuDpb2MbOE1jg
	 HroYWnv0h7aY3TV8EIKjQrg38fcpAFtGJ9AUjLP/ZGlV/5otaavakP1ObmZcIqPkTs
	 3UIyM926nHEIw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 2D19024006A0; Thu, 24 Dec 2026 11:43:33 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-scsi@vger.kernel.org
Subject: [Bug 222477] Virtio SCSI disk names swap on warm reboot and cause a
 root-mount panic on Nutanix AHV
Date: Thu, 24 Dec 2026 11:43:33 +0000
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
X-Bugzilla-Changed-Fields: cf_kernel_version
Message-ID: <bug-222477-11613-7gnoYcbcG6@https.bugzilla.kernel.org/>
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

Vivek Anand (vivekanand.devworks@gmail.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
     Kernel Version|                            |7.3.6

--=20
You are receiving this mail because:
You are the assignee for the bug.=
