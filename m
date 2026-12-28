Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495302;
	b=g2JVEIlhe/Dljbjw9D74p1wUK+Cfw3/zlU6sltH85OOVVER/36whuFXSicWpqvBZqp2U
	 7DT7YIVWfWnMTq8SfR8OxCQ3Y5D/rM8/6+rKKllnQWqZNMUPpAaWwj9WeFloPRWje0MNp
	 2Ti1Oo4ngEKj7uJglXtmezt5sLHmLU2Bg1R5sgZQdmL6F199LGI/c5Ofh4rQcCW0sn87n
	 BV4mmTnNtbqbiHt6NTkTEsvHpP7QC9nYikbDm+NwsAUd6ZuVP/ukUe8XrPSWvhg1XigCU
	 c8sdVRvP8A90aUzkDsPRVzTFAVOoonSICBPUHN3Hp/7HlgpgU7MNU9fIlCI4NKa9qOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495302;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=CUkyhLQY3QiClodA3XAkCFVPOfsyW0WSediBvKpj2Bs=;
	b=rueWrJm1Rpua8sbhhlz35xFa1hoFSDAQaPpP8gDWGsRfltGXIvjl3H/+Efh1iNQvrnri
	 zivpPqrkYYFniDYZ1z/R6N+n0MCZ4NKX5n51ZwIK4O6Q8ocGTh/nQs5AMp94VFY98+MkW
	 Z1hBzqybNOlc7EgN4FcBOECrhqtzeNtgPb1McIEhY5EBEVrlwFEUFOHgSaG7lqXrj1kZO
	 Gn7R2lr36OUpa99ahjSrhYLnIF6fgGCSla3DI5c2J49NR3PbXMfnLUyVQZYowVXwuH6+j
	 oYxXJtwDqTYY6jSomDW90WWVxIGrk3uZDLd1UPj3ll53tKyPKSkp7nhA/C6q9eXW6Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvhVFo8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B07606A31F;
	Mon, 28 Dec 2026 22:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvhVFo8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C523A1F000DA;
	Mon, 28 Dec 2026 22:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798495302;
	bh=CUkyhLQY3QiClodA3XAkCFVPOfsyW0WSediBvKpj2Bs=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=PvhVFo8Ar6AgESkA+jYxaFAK2abOPWQmGLJib/igNHC6ElNLrsZHX+xgLGGEgJEBd
	 vtfza967PH1nD2Y2GePn8NcegE3sp63TY1gNlOsNbPOIGqArH5EFAewc6WMSt+lMxm
	 UZFlNKD96i31p6Oj8UCbhT/5HdEDOCou2idMVpbEK7N5hrJRZrMmqhAWAg1U1NGeGP
	 vDGtlbyw/aeYp2M++G4gp81JysL+FR7WVPsujScc1BDVOdXunW/UqRiKiw5Gi/QweJ
	 jm3ayY6yV05MAwK5ARZfC2eJN7gzUQeZxuPBFvh4NZw2u+OLzWBv7pKszsysspIrKv
	 RSL3i/M/rvNQA==
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: James Bottomley <James.Bottomley@hansenpartnership.com>,  Andrew Morton
 <akpm@linux-foundation.org>,  linux-scsi <linux-scsi@vger.kernel.org>,
  linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: [GIT PULL] SCSI updates for the 7.4+ merge window
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <CAHk-=wg7_XYxWz6au104XOffJ77exZHzSaEsMNVcgWXYW2VOwA@mail.gmail.com>
Message-ID: <yq1pkulqdk6.fsf@mail.kernel.org>
References: <4752c5e1559c67dd17e574a69055b11af39b6c6e.camel@HansenPartnership.com>
	<CAHk-=wg7_XYxWz6au104XOffJ77exZHzSaEsMNVcgWXYW2VOwA@mail.gmail.com>
Date: Mon, 28 Dec 2026 17:01:40 -0500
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


Hi Linus!

> So I've merged this, but lib/Kconfig seems broken:
>
> +config LIBMULTIPATH
> +       bool "MULTIPATH BLOCK DRIVER LIBRARY"
> +       depends on BLOCK
> +       help
> +         If you say yes here then you get a multipath lib for block drivers
>
> why is it screaming? Why does it have a question or a help text at all?
>
> This should be purely something that any multipath users would ask for
> with "select", no?

Yup, already fixed:

  https://git.kernel.org/mkp/scsi/c/f9fa2918348b

-- 
Martin K. Petersen
