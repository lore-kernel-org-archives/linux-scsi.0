Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839712;
	b=cYNy2ps/g/3j4Q6HRxwgPjtr6mop+2RCL9vJdq0PUyRsSpSw7d0PFwAKlYTFqFkGGd5j
	 SVbHo8poOeE6fbUqZlhXgxPrqjhfSYlqqn0a5KdMuwCkMu3tHRly/jjXCs+Xih7OUjYJm
	 VZP1wUpjV/RGPQEgX6bdZWnRqTyq/xWHqWbfvQ0U3MZKggzxocQ9LHdM2aFoealsfDtDA
	 ioiwcxUXnNyl7qheUx5ajUfqPXfZzKGXWLDy7Mg4ed9H81Dq2kOO9knmTyAELIPFjw17s
	 YWyc6773OWV00CrO1BprTFNTYkn/ArZPSjS5HoPf90IS2UMD89LRYWKOm3JierdS/kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U20tYvYCMYhbAwXa7z5z4rkh6m46XHhoY5fGkzXJPa8=;
	b=rsomYPL1agWv1I2/A6jUQXVLFT/6fcF5nfR1jfvf5jKe+UFKf2inEt1bwz8FYzU6cxW5
	 y0R3uuOArncTAaAqdSqA57flBASydr0djqkZdRUf6rJvqLPlGR4fQdGSOi6doVZbssiUw
	 r9CkDZJ50X8YfqfmUrjJckHP5DQqIYHfJNmmuMsTZXrXyOd8zaWbNEMfi6Cn4OxBubRbq
	 OE6cGpS3c8c7FhXW63QV0c8/MWsQ9E8wM3DAy533pyTnkezWhdJTFkSn9Koe0/NEcz7Mh
	 IpzyvyGCi9RBMkcq8GNz6e8akxFCl1ierQeDG09Dk2606h2XDZO6xPFnmXfQYTpo+7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOJ86zH9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FC2606EB15
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 07:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOJ86zH9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ECB41F000D9;
	Mon, 21 Dec 2026 07:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839711;
	bh=U20tYvYCMYhbAwXa7z5z4rkh6m46XHhoY5fGkzXJPa8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VOJ86zH9bhpUZyHDdpxKgMOYuABWLHs+GI5FdmFB13Hx5Z5+9vTZoapHFobRqPX+D
	 cLaC3vtTZTCwzqbAJpjiImtJiuGJ8sIpPfuWKPSb2WlEMyqqU/KdgtlH0lKHLsXOf3
	 u3tjnM61mviYJxaCSkUIFZPUCVqZ3vlUdmMHaQJyfrYS7jURRh+CHMmdZMX2I7UspD
	 1GDoaU/BYjUvyNXzIrBWPW6+zeRdO5S7HkobcEp1iSNRSsxy+qeoa5kYSopc2yf2bM
	 f4loObCWnzTxY4ttXOe17vd3/lCd0cpCtWfrj9XPkcrj4t45N4lCi78oRaz2VgTBrQ
	 ++rjyiEAhM+0Q==
Message-ID: <sashiko-outbox-281147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: ufs: core: Stop reading
 dCurrentWriteBoosterBufferSize once it is unsupported
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261221-b4-ufs-wb-v1-1-b1067b70486f@enser.io>
References: <20261221-b4-ufs-wb-v1-1-b1067b70486f@enser.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 07:55:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: ufs: redundant avail WB buffer query when
  wb_cur_buf_unsupported
--

commit 127e312e7f68d27b79fd8b6614edaffa02e3429b
Author: Erik Peterson <emcp@enser.io>

scsi: ufs: core: Stop reading dCurrentWriteBoosterBufferSize once it is uns=
upported

This commit adds a wb_cur_buf_unsupported flag to struct ufs_dev_info so
ufshcd_wb_curr_buff_threshold_check() logs once and returns false without
re-querying dCurrentWriteBoosterBufferSize after receiving -EOPNOTSUPP.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index ff3a2bc49d86b..07c200fa69fe3 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -6567,10 +6567,18 @@ static bool ufshcd_wb_curr_buff_threshold_check(s=
truct ufs_hba *hba,
>  	int ret;
>  	u8 index;
> =20
> +	if (hba->dev_info.wb_cur_buf_unsupported)
> +		return false;

[Severity: Low]
Does keeping the wb_cur_buf_unsupported check inside
ufshcd_wb_curr_buff_threshold_check() leave a redundant
QUERY_ATTR_IDN_AVAIL_WB_BUFF_SIZE query on every runtime suspend?

ufshcd_wb_need_flush() is the sole caller and queries
dAvailableWriteBoosterBufferSize before calling this helper.  When
b_presrv_uspc_en and wb_cur_buf_unsupported are set, that synchronous UPIU
query runs on every runtime suspend only for avail_buf to be discarded.

Checking b_presrv_uspc_en && wb_cur_buf_unsupported in ufshcd_wb_need_flush=
()
right after ufshcd_is_wb_buf_lifetime_available() would avoid the dead query
while still checking buffer lifetime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ufs-wb-=
v1-1-b1067b70486f@enser.io?part=3D1
