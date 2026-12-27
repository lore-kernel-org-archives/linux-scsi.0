Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411366;
	b=N95hki6cGRL3b2lDULFvaHNrTsgkGEZ0xEyMl4M2g5Q/y/JB3/enEGhBJ0RMV1g6TJDL
	 n7VynnfRxSlAfwBDrmyzOtvs3KTJq08CTCEhwAVTYejOqWPpZWi1a6TdJQcwjvZOVC86v
	 nzXmyvxNfOgRPT45kXDkx/TaQjESUffvzUD+jju7XQEhXzE27QRjimktovmy89KTSiELT
	 K+CLgw1sq6S1BfCnBWHcAU4j1tPsiUWU2+bQIR24wIjuSVPacrsyAayGYs8TPcsZl1dQa
	 tTwSzvirW3xmddm2YxA+mXcvbv1BYGpcZflVBfWJVJGQ5W1bMs4vtbxlI1lpstzHRlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411366;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7Jq1HD+4/Q4jtAbMF+xPgJPZr+BbmUqMmIdAiAZZwUU=;
	b=ZDVaJBaIOG/4foVyUzoLFLE39MyR9T9JCZ0LLSgMFkLxc8lLurRJPNtWTGBy1t3nayUk
	 9Wldao7PYkDeM1G/WkLkj5NcMUaPOxu34L7Oi3RcCJbJPFBNI1E/NZZF7G4kmyYljyHbt
	 8LAZYMZDeA/HZJp4RJVKsvmlvbtpNkWaqm8/IxVpkb6LljMnuUQhoezoxeleBabGj6wNp
	 ufYbGlwkWXYJMihGIBiNVJwLXSI8q0l6vOJpHjG1VACLMIfGC7D0mRPfjIqITmWJJ/DKM
	 k2ku5CAgAZGUtZfTCSgMYnJVdo384Hk0jIapdHhg4wMol3LRnRmj4bqQAYhxAvEfP2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjwnsDGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCAE606A31F;
	Sun, 27 Dec 2026 22:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjwnsDGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB7461F000DA;
	Sun, 27 Dec 2026 22:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798411366;
	bh=7Jq1HD+4/Q4jtAbMF+xPgJPZr+BbmUqMmIdAiAZZwUU=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=BjwnsDGnnsBuza5axIiVmT2T+rm8IU3l0w8UiApjR8gnKWPC/fc19weEH75FIn3jI
	 QdFLb8reP69Oya2hwMC2HqCW8wn1FhjiZE47zySbhe2rQaJHTrqTzEZBkfN0OFMFQk
	 HpprYVuVi95YCFtP5L88Q0rjUpasIwi522Sz+/eNmPLAiuuzPaaYrxmrMhzA2iOTrD
	 3jURnCJjKNHKjHQK5xeQFOKobhYDba4Ghex8QVlDuwXmMcOqNGcR+7lqxwW7vqUKah
	 sZBNhTIooMawoTDGD3XiplskNXqmo02ZuxNg/lJ9R8eExm5+b1oe3soxWW0PAFH6oF
	 NlHhgyj/HfABQ==
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  Arnd Bergmann <arnd@arndb.de>,  Bart Van Assche
 <bvanassche@acm.org>,  Chaitra P B <chaitra.basappa@broadcom.com>,
  Chandra Seetharaman <sekharan@us.ibm.com>,  Damien Le Moal
 <dlemoal@kernel.org>,  Douglas Gilbert <dgilbert@interlog.com>,  Hannes
 Reinecke <hare@kernel.org>,  James Bottomley
 <James.Bottomley@SteelEye.com>,  Johannes Thumshirn
 <johannes.thumshirn@wdc.com>,  linux-scsi@vger.kernel.org,  Louis Sautier
 <sautier.louis@gmail.com>,  MPT-FusionLinux.pdl@avagotech.com,
  MPT-FusionLinux.pdl@broadcom.com,  Nagalakshmi Nandigama
 <Nagalakshmi.Nandigama@lsi.com>,  Ranjan Kumar
 <ranjan.kumar@broadcom.com>,  Sathya Prakash
 <sathya.prakash@broadcom.com>,  Sreekanth Reddy
 <sreekanth.reddy@broadcom.com>,  Suganath Prabu Subramani
 <suganath-prabu.subramani@broadcom.com>
Subject: Re: [PATCH v3 00/12] scsi: Fix Critical and High issues reported by
 Sashiko
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261217180314.3449707-1-lee@kernel.org>
Message-ID: <yq14ibys5wy.fsf@mail.kernel.org>
References: <20261217180314.3449707-1-lee@kernel.org>
Date: Sun, 27 Dec 2026 17:42:44 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


Lee,

> These issues were reported by Sashiko.

From the AI review pipeline:

 - Patch 1 leaves host-aware zone state inconsistent. A successful
   COMPARE AND WRITE can cross two sequential-write-preferred zones. The
   patch advances both write pointers but opens only the first zone, so
   the second can still report Empty after being written.

 - Patches 5=E2=80=936 expose a PRP overrun before patch 7 fixes it. The
   corrected cursor can reach the last slot of the allocated list while
   the old chaining rule is still in place. That rule can put a chain
   pointer in the slot and write the final data entry past the
   allocation. Fold patches 5=E2=80=938 together, or land the last-slot fix=
 with
   the cursor change.

--=20
Martin K. Petersen
