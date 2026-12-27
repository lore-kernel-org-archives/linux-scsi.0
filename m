Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410486;
	b=ORN16d8P7fZ7tVU2bPm4Nt+5IuKNGgeetqgCK/00MzcIcXYdtn6ufidXbrbSuMR05dZ3
	 4pn9WgNI/RdiNM+MkTidqyT4ELd/s22kcII6zEbs5DwXn/aJwtZ0fNqvb6KVqheeVq1Cw
	 lUpsYTMoeA/SaR5Uof51A9O8kNLonfHy+FQrMM32JxpMA7f3dHOV2cIvq1DTC3lZmYAp1
	 WBfeGR/YUdoEsV6f9ceQovSl1zvSy2bgMym2+84glohQEt/IOi2AwJdYJ3wVAQckHYLv+
	 EG7w4Nh4k8kP5+zK8FR6nWFVrsgoj1qhEy3pigfBFsF3jB+n+splwth41UF7q4A+0Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410486;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=jxqMXAqXrOponCC/cWT5B6FXJtMji5Bak6QvHOO2vD4=;
	b=W98N55dDUHzN9W9aBfP0ZPcpmDPkAawEUYHLxLxXCq2brvTo0exXciZUxd9mlqi2temp
	 MdMRYBIZhXXhgC3gpxqVPL8DWsbJpJTBWNuw/LVO/rRNMOjwevfhsikb7/m6+EV7Uo2Se
	 s4BGJvKa5yC2sef8nKGZBX2qR3g3xdZUp8sQiPHlvpo8cHhR9vFB4KlFo76IUebc93uXG
	 uo+B1mPqw/wSYSh57KYEFUm5DYVDOfTDfwh2N0zHMJysVyRvhqjNQbyGw32SiexxRLi+/
	 Av3C4pz0K+blaQe7JwKEUGVBAf/Rua0qH+N0pJnC9aaIR5bts/eBm1QECJQkfI1PmFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFExxA0I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30371606A31F;
	Sun, 27 Dec 2026 22:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFExxA0I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92E6C1F000D9;
	Sun, 27 Dec 2026 22:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798410485;
	bh=jxqMXAqXrOponCC/cWT5B6FXJtMji5Bak6QvHOO2vD4=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=IFExxA0IsDWATGD7iZ8gvcI9QRo1GSLznhMiCOaOqs6dVGpK9fk7Y6KIcOrEyPuP2
	 mLW5QcpaZCRymLq1onTzmuQvRcV/c0soF19B0tOwWv8/5gf0XzpkZBaviGIbKsCaeV
	 aucbZ9ogbRtmBErg0LLozkonu3q/Rlp4oFzln66TrwGvheYQzTHv3Puevf/71t80jf
	 vnpJkOTPOO3wLWvD0IYuxXlyXQeY1zAs5qEGf/JKlfqmvQWvK07d+6bsxkbuXDC50I
	 YfLL5DzpjjGKJqdYvI/JJnUTjKBhZjzuhpVePWmMwtN6Ltobk7bMep8dT/2sljj0KB
	 rWZfOWeLVLT5g==
To: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
Cc: Dongdong Hao <doubled@leap-io-kernel.com>,  "James E . J . Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K . Petersen"
 <mkp@kernel.org>,  Damien Le Moal <dlemoal@kernel.org>,  Hannes Reinecke
 <hare@kernel.org>,  linux-scsi@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: leapraid: don't warn on a task management request
 from user space
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261224152947.580581-1-hmjm081106@gmail.com>
Message-ID: <yq1ld5as6jd.fsf@mail.kernel.org>
References: <20261224152947.580581-1-hmjm081106@gmail.com>
Date: Sun, 27 Dec 2026 17:28:04 -0500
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


Hezekiah,

> The func field of the request is copied from user space by the ioctl
> handler, so WARN_ON() here can be triggered by any caller that is able
> to open the device. A WARN_ON() is meant for kernel bugs, not for bad
> input, and it panics the machine when panic_on_warn is set.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
