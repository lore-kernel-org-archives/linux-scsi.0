Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679922;
	b=PMdDlcxa0zt1S0WM0K94I3SD3hRhsyYVizVyMoasqBcVfR3PHlDzwuqwlzeSVbQtksLY
	 /qED3QM2KRZYzc+0OfE81QHFdpeGwHrKzYY5ksH5Gr5sDUo42krHzsAQ/j1ujWNdtQ7YI
	 9H90ql9CbRxhMkb5Io1WQdKxYYfVyZ6QEsLlXyiddG6yawIAYExjFVVOnBWXp0hdlL3xf
	 3LdIoibNyugq1yx+nmYrKnouFWvGLJhyFhtB4x1lLjQlg6yqrOn3gD8hHNBnjzEfbN/sO
	 4DgMhTJiMsX/Fu0/tad7HK6Jx5aZqNSVMDch6geogaf+hysGX5xzHZbHTeqvjfnRANg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679922;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vhNnVfejBAO3umd3ta22ZLzPxxVWO4NEzv3ehaUJWXs=;
	b=BPTkDVlkdfuHkSPH5uPwIZo9XVFb2sYfAbKRXbIL3jVXN6+hrVkebA+0WOtyBFOGRmuX
	 kHi5aK4PGAoXmDN2XnKeuXQa7PHLqgmKgG612md/b/6kde1h6KqR7JEdsSOPiYysyf5bK
	 SiMhDkwqbNxYEStwW4UHLuDc83gVhi/DylDNuHwIk4DPLWZYLbZSWsoSdPN2hlUvy5ped
	 rCkogiwwdRHi4Lrc9/YN3CALgw5PGEM5SuIHcfKGS5wI41CbItZVa/jzf3/c2+w0zQVw/
	 yM+N1I5+wHdl0yDae+sZM6MmdsdZO1AEfizMF9HXu42JkTaOeEriG1r7I/rBMEgCowg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRyQ+oFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250EC606A334
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 11:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRyQ+oFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4BC51F000DC;
	Sat, 19 Dec 2026 11:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797679921;
	bh=vhNnVfejBAO3umd3ta22ZLzPxxVWO4NEzv3ehaUJWXs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IRyQ+oFY3lz131r2+SsFFmgc5suZLSr85Mjwk+2r06toWHHJRZc2uKRvdcF8agDhI
	 RNVGCUitaNILOiwFjT0VYB0BUaulvwrIIz+VsMQzpiByeUGILtVPg/nnEoyIUSXYs2
	 11H7DxaWwVHfdvW/bIWw5XBlul4odQZr7cNyC2tTXG57L/tBwouoyWW04jPTHo8+ZY
	 UVCn6yHmXSL3ci8PBv24hJYI7huJa3jNoRhSA4CtiBMiH7b6ifPK03pH4ai78FIo0Z
	 R24mJXoxmv3bgU4J/D0oAdGYK7+1J3a0vMD+9BJhhk4kxJL4CrJvZMakRsjZo5Vkdd
	 CMAWToYeOkB6Q==
Date: Sat, 19 Dec 2026 06:32:00 -0500
From: Sasha Levin <sashal@kernel.org>
To: John Garry <john.garry@linux.dev>
Cc: Xingui Yang <yangxingui@huawei.com>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>, linux-scsi@vger.kernel.org
Subject: Re: [PATCH] scsi: hisi_sas: Don't hold hisi_hba->lock in the v1 CQ
 interrupt handler
Message-ID: <ayZrME2LIdjNne_v@laps>
References: <20261218164812.3544432-1-sashal@kernel.org>
 <9488201b-d962-4acc-8302-82d250b2c27c@linux.dev>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <9488201b-d962-4acc-8302-82d250b2c27c@linux.dev>

On Fri, Dec 18, 2026 at 06:02:34PM +0000, John Garry wrote:
>On 12/18/26 16:48, Sasha Levin wrote:
>>Fixes: e85d93b21267 ("scsi: hisi_sas: Use device lock to protect slot alloc/free")
>>Signed-off-by: Sasha Levin <sashal@kernel.org>
>
>Note that I really feel that support can be dropped for HW like this. 
>This is now quite old and was only used for an early development 
>platform, and has since been succeeded by v2 and v3 HW.
>
>But the HiSilicon SoC maintainer can decide on these issues.

[ ... ]

>>If I read the code right, no v1 controller has completed a TMF or SMP
>>request without hanging since v4.18. If nobody uses v1 any more, removing
>>the driver may be the better fix.

I definitely agree :)

-- 
Thanks,
Sasha
