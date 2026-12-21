Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891028;
	b=G3Bp5USXP6ZcLL0mDSN2NN4CpM0bzTeZzdrnaHwxi3f7uBvhmFilJcS1jSscr/wPEhG1
	 GyQLeTORNjSHBUbezcuO7YbIC7dN0nIlJZbGnpen9BNZopgFXOcpsVddOBVhsqIJI1Yy4
	 v3mfRfb5VXjJ/EtyrV3UsaKRk9+skssN8soMVsqL86AUs8xE7OpumPr/E8Pt5D8Yxb/WA
	 5zjb5Nu5LuSMOnQZIwM6W5V/v3Ib01uwZ+/HgKbqW//0EzRxBsW0K108Tx+zxKXhJw0V2
	 B0FkyS3PCCfkZPN3o81XnoHXCFpWJ7BFgjA9Rc5XsDVy6Rd/zDTK2LnfJ3WnEfHO1Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891028;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=d4nxLsG73TAObTGD/UYnxI6KTUBp12X51UR5Fle9AY0=;
	b=iz3NOgqgnNhSIwgg3qznYoeLAkkDqCHmAsym3CGvgldFhaEl4gnNsMN/B2+cAaUDo0wT
	 t4ERZizg6wErAUcQN8sp6kj++CfYWg5K/KfC4Y4rH75xqHHVltOjnTbDr1HgPJmpUoLmN
	 8wChOVMXUevS+VOuziV44poJz6N+2n1Ut7FiXveowdR/r1ClcjyiH4TfKh145IBahKa+R
	 XvwZTGB4e2DXiwzgSlUmijWJkBV1zwTWpBZA6hT7BX1tl31G+wkfrgrevEBlfRiS1HH49
	 soQrWsbu/jQqg5q3bcACsOy5nQtZTxFMD9X636Uhw+BsAvd6C+ko5DswrTnvDAI6uzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxytOwJ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE23A606A31A;
	Mon, 21 Dec 2026 22:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxytOwJ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF491F000D9;
	Mon, 21 Dec 2026 22:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891028;
	bh=d4nxLsG73TAObTGD/UYnxI6KTUBp12X51UR5Fle9AY0=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=nxytOwJ6tJcSjRRBx4UVAOX6veLXHUXceMNE320Y4eh/fj8nszJigKsAv82YXe6dQ
	 ZH1sCRZZOTVMyZXv5BiJTOOJxhjxlkQhx86zDppeY4swYhjzx6PBe/OiFSznp74P1k
	 KZhnHyZvUIvA3wXnct+ml38VRPFCirj6ibHIzyNgY4NBVbRomvwi/1870waxia8p/7
	 E4/yXyO3AtiUc5o1KUfxUE5Mi76n6fsuBhTHfiru+0P7XTzpGruC0EfytmJV9kcw5f
	 jj/d+MaPAU+CQoM9mxKVUSuVmHb6N+x1OvWS6XVk/WFBB8BIKGuEnON9Vu/bX9nYnP
	 TBPzNMfhyPQtQ==
To: Geert Uytterhoeven <geert@kernel.org>
Cc: "Martin K . Petersen" <mkp@kernel.org>,  "James E . J . Bottomley"
 <James.Bottomley@HansenPartnership.com>,  John Garry
 <john.garry@linux.dev>,  Hannes Reinecke <hare@kernel.org>,  Andrew Morton
 <akpm@linux-foundation.org>,  linux-scsi@vger.kernel.org,
  linux-kernel@vger.kernel.org,  Geert Uytterhoeven
 <geert+renesas@glider.be>
Subject: Re: [PATCH] lib: Make LIBMULTIPATH invisible
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <1e0a30d0d022221b407e7befd6b27bfdd7735ef1.1797412016.git.geert+renesas@glider.be>
Message-ID: <yq1fqvqxp2s.fsf@mail.kernel.org>
References: <1e0a30d0d022221b407e7befd6b27bfdd7735ef1.1797412016.git.geert+renesas@glider.be>
Date: Mon, 21 Dec 2026 17:10:27 -0500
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


Geert,

> The multipath block driver library is used by SCSI multipath support.
> It is already auto-enabled when needed, so there is no need to make
> LIBMULTIPATH visible, unless when compile-testing.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
