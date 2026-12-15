Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307429;
	b=oAfDz/MmbGF9t1czX+8hHMJySABF+2Z5aEQ0hgQfGPuX6sjx1G24BrDXgJ/FKItzKCdL
	 rv7lQL98eYAKEBIsADGvLscCC/kcaO4I6c1Mp0K+6J2XiDJ9Cnl+4uB3cb+RGcK2tbb88
	 7wxxQh4FBOnxn3RWAyO1/84umgRHEX+L5dNl8zWJfhrcZtjgj3ccXHaBzS/jDdYf03T7G
	 QMEKku4p0uIei57KNtyVxzPUv8DmPEMQ1kPS0ImbpXD6XvbdAtcjosZ74s+aAGJ/RfLp/
	 0tyaTL216xebgH0PxVmvkGHKCm2/3scdaJq3o5I//gsVqqXFRx2ou8pItDvz+mViA3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307429;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=uhlyZR0Haq/WtRRkmb8VcTHlwxuqRPUabWxpN1ea3zQ=;
	b=cRkB1Qe7a4li/Oexb44l4mkSLBTL9lnVSK0ZnTocse1tNV8TkPE7yDt6c1H5QZk3oXgi
	 DbtPOfh3/1yfAz1NHwdj8avK9mlWJ5yTMqE0OgMHPPnAkC44Mb+zwARjE903GlOmE7w3v
	 /Qqztu9bk+bxmD0FjKj542XKUQTwe9IzSZqL96JyUvx1zskRSmThGzB14/Kmwulqknbdt
	 clT5Jo/g0kFqYIDvcFCXCCMdYUJUPLVvZfwTmeC0k8JCBHFfmUHGCd2OraRTCFHjlr2Y1
	 XKNbIPvOvli0rohky1/7sOerdUWJ5A23s1cBgifwAcBW6gw3m1THCW/3hcZp/l2+5Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gC6xTjit;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B1C606A31D;
	Tue, 15 Dec 2026 04:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gC6xTjit
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D99B1F00936;
	Tue, 15 Dec 2026 04:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307429;
	bh=uhlyZR0Haq/WtRRkmb8VcTHlwxuqRPUabWxpN1ea3zQ=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=gC6xTjitT/voC93JuHMayKjx08pnJzLTFh5w1mtmQW7H8eaBhXRUcMk7zI8QCzfvs
	 pwUpq8DblAsEe4P1fNLUtVbq4U+8aEOKDige3SHgsdCOBZgUpB/dmmbfmg5RNdFR5G
	 Mx3/7Xf1MYGIxAGlXRQjTexHhhx4u8azd93CCSudATc4hIVfGtbE8auIOGqteoj8oo
	 XShTcwCX2FTevcwUhub3q93S5pga9fTcwHbPQl8UiIzCJOla3zrtHONGeFb8n4V4vf
	 DH5eKeP6EeBQWcVBV+UxYXxeXQZXn9vVve4RsVCp2pfnzPe+Fh05xG+YvM32RUk2OS
	 Nj3u9BWu5LJ9g==
To: Ian Rogers <irogers@google.com>
Cc: Nilesh Javali <njavali@marvell.com>,
  GR-QLogic-Storage-Upstream@marvell.com,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  linux-scsi@vger.kernel.org,
  linux-kernel@vger.kernel.org,  llvm@lists.linux.dev,  Elkin Cruz
 <elkin@google.com>
Subject: Re: [PATCH v2 0/2] scsi: qla2xxx: Fix format-string and stack
 overflow bugs in qla2xxx_print_sfp_info()
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261211053731.819146-1-irogers@google.com>
Message-ID: <yq1jylb42cz.fsf@mail.kernel.org>
References: <20261211053731.819146-1-irogers@google.com>
Date: Mon, 14 Dec 2026 23:03:48 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Ian,

> v1 fixed the -Wformat-security bug where qla2xxx_print_sfp_info()
> passed SFF-8472 transceiver EEPROM strings directly as snprintf()
> format strings. Sashiko AI review on v1 [1] flagged a pre-existing
> stack buffer overflow immediately below in the same function's
> PRINT_FIELD() media block (leading to changes-requested in linux-scsi
> patchwork).

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
