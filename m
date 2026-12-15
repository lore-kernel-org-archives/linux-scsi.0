Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306869;
	b=bgQt+zuAVTOJi01OJqLfOjUOo6CFv8TYh76jYUEqTUu/wAWUH5SL2RoczcK1r9sDf9WY
	 OSo7RpieOJ6UTuRNsP7sr3P7ukar2QyP0ZQn5m63Nfr9MwrPLfDbwNaphk76FQwV3RmIK
	 rbG9sdgTwBPwODIWwGR2kHkdp3oCDp4vnWp+gRZ9vl/PZxZkqmX2CBIyGUJUzRvyeKEnh
	 2XoWC1KvC1NwPSJUZ7JQhAKFhEoyaETi/fM1oFhpxLLzs4a9gv/dcIfo2HBIQmYf1cKEm
	 sc8mPkFzr1AyixlO5RbfLUWUPY8z5IPZ4YLQFVqELZ4S4Gthh3l0s42LorfrXWf02oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306869;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=taeaaUpDAlnEyDeRiwKWWkagLN8PMhqtEGsgxTXFYa0=;
	b=deuj5Tfxs0CgsLNkchckpPXSwWUCbPuEPlw5doMim5FLWr5ySMsijZhZZdvs1Parb72G
	 iwQZXgC2mZoxNCoxER8BqKTE9IngiyspZ/88n8hHQlCnS+6YYTL7zK2foWzxuIIKiUXub
	 b1nF0UfLqhiMEJzAe5AJpXeF3hO4nk2fPvqM+1Fp8Btiuc/niYO5HbSkI39S/u5eUyj5d
	 l/ZqHoWNb6xdbRuan0ZuMWYeqFPsiZ13+ho45W55CeRtPUTuS+sBnsrEM9pLjJojK7Pif
	 NMKn1LiSur670p6n5R3sE7dGXNEN+yk1dhZlLKg6K1Ozp+slOERecVO3Vcisy8MkX5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j6JR1Z/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECC0606A31D;
	Tue, 15 Dec 2026 03:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6JR1Z/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6381F01564;
	Tue, 15 Dec 2026 03:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306869;
	bh=taeaaUpDAlnEyDeRiwKWWkagLN8PMhqtEGsgxTXFYa0=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=j6JR1Z/K8dsNGQQ9676fasIJaV30zRsN9pl7OqI+it+Y+tZ6neqG7TlfzchXY6IIA
	 zINshAxkCm709OUFMiA6Ubl5Fu5DbOp+9Q5+62AMrrR7QomVwLSpyvkuSWTtoO0Y3i
	 qcnplABxUnerx/+VFe54T5SE4FUP2GsuEA0NhnZggGVI4fGvoi00RvrBO5WmBJZYER
	 8C6apUuP0tX1eflVhL4LfM3sLCX8RYEnQ1Oa75HA/GA+CCHLF63lf082rQolxZMCCI
	 XYDgaTRIo5bTGp+LIR1ZeBmMeawqrC0ieRKVrMxNctwRGcF4HDbuynbD46ne1eylrQ
	 /GEc49th5YiHQ==
To: Ian Rogers <irogers@google.com>
Cc: Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,  Kashyap Desai
 <kashyap.desai@broadcom.com>,  Sumit Saxena <sumit.saxena@broadcom.com>,
  Sreekanth Reddy <sreekanth.reddy@broadcom.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  Laurence Oberman <loberman@redhat.com>,
  mpi3mr-linuxdrv.pdl@broadcom.com,  linux-scsi@vger.kernel.org,
  linux-kernel@vger.kernel.org,  llvm@lists.linux.dev,  Elkin Cruz
 <elkin@google.com>
Subject: Re: [PATCH v2 0/3] scsi: mpi3mr: Fix error return, start_time, and
 timeout check in mpi3mr_bring_ioc_ready()
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261120190031.1587531-1-irogers@google.com>
Message-ID: <yq17bhb5hcn.fsf@mail.kernel.org>
References: <20261120190031.1587531-1-irogers@google.com>
Date: Mon, 14 Dec 2026 22:54:27 -0500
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

> Split the mpi3mr_bring_ioc_ready() error-handling and retry fixes into
> three independent patches with individual Fixes: tags as requested by
> Laurence Oberman:

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
