Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918255;
	b=xldiLpmdQN8oj+h1nm3cX25LCXkW1TzQP2otq7+mB8UKfm3IJc+mrvxaNxxP92oiXJGl
	 9aj97Kvr2eEMB8hoTX9wBHxeDLinfiM3PfZHWbrj9QcV3JtkvejXygjCT8hOJ2ZC2Ncus
	 5Iqd4rOkbJoTyMPfMctXYRYRQxZR6w0tIEsDQNFINqyVMX/z+BVYdsGiPEGrBEbiUZT7J
	 9GK2VCFgY0CiaSEusrZNrY0qox/20w0EZGpQVvflx+sOgeYwbyTTAUICyrp9O+SxQ+jDK
	 Gtxx+DNROgx4OtRxb1adHwFvqLbpMgK/L6t8/TSNcZXrPFTRPqY21NkW1ChIc9FNXSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918255;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=t4u5/5QMS+XWUl4NPHWH3NRVxPalWQsqwgb4p0i1iBI=;
	b=QpUwqYXfYkGJtsd35aNcbwm3+53hQHhzW5K3v5Y54wUHdZ4ROvwWvyeyehLNDVEkDaBU
	 XxbyHpx5ggKDmQpgi8AoX/+ZLnLxf97VUMPGO4A9AklYwObwMFKg0TWcuJLbQzQPAHeCU
	 ZVIreZS5p1x+ZorkxaNrrMkAPFxKfRxEB+miKmIiTTKlo8ESTe50+PWZcvmhSjf/n9WhU
	 0fMVsN+1U3Z8Ojqk6C0OaUciMHu7XXjYs7m1Z6qZzeUqJrcbwYN7VkXDJRadm4qwH1Zdm
	 4vzBOhBjrIdZggYrr3OrHNhpnOnftpwgesqCiTnPAVLu+E7IkOiioSORJ05HQKrG4Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEzRT2uD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63429606A31A;
	Tue, 22 Dec 2026 05:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEzRT2uD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 952891F000DB;
	Tue, 22 Dec 2026 05:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797918255;
	bh=t4u5/5QMS+XWUl4NPHWH3NRVxPalWQsqwgb4p0i1iBI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HEzRT2uD6rgWI0QM5KgFw8zFZ1lIieJ7dYQE+4NmApaqBpp3d1ekExnw9DEvjL/eK
	 yJNXnQZKZLdCatftjIVGiXWJxp/0NhAkA2SzGoYw9MYQDHIpi7gGbrSHjAtim6Lz/r
	 FYfzp82JPqpMvcdteS5ahJsdmvBOOKDRAN/0e/3Y5C7L5R2JTs33FrCwVCaEYcS/dF
	 ieD9C7UoDX/Ci/sxM0gMELqTQpduj5LZONBDRT/jZlbZ6mBlaH4p5tZ83NIYJGsI1h
	 YIaPdRuKjKmsi09JkrmXrCP9aJJQNpTbFDNFcq/8m+6qE+aPby7dxIunK+94c90Nhd
	 2IW89dN2D4Xow==
Date: Tue, 22 Dec 2026 11:14:07 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: James.Bottomley@hansenpartnership.com, mkp@kernel.org, 
	beanhuo@micron.com, linux-kernel@vger.kernel.org, stanleyjhu@google.com, 
	linux-scsi@vger.kernel.org, alim.akhtar@samsung.com, bvanassche@acm.org
Subject: Re: [PATCH v2] scsi: ufs: core: Clear clki->enabled on clock enable
 rollback
Message-ID: <ayoOCjIy30Rey-hg@debian>
References: <20261218-ufshcd-clk-rollback-enabled-v2-1-0386b63a2954@gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-ufshcd-clk-rollback-enabled-v2-1-0386b63a2954@gmail.com>

On Fri, Dec 18, 2026 at 03:48:23PM +0000, Jiang Tianyou wrote:
> In ufshcd_setup_clocks(), if clk_prepare_enable() fails partway through
> the clock list, the error path disables and unprepares all previously
> enabled clocks but leaves clki->enabled set to true.
> 
> As a result, subsequent clock disable calls will disable those clocks a
> second time, causing clock enable count underflow warnings, while
> subsequent enable calls will skip re-enabling them.
> 
> Clear clki->enabled after calling clk_disable_unprepare() in the rollback
> loop.
> 
> Fixes: c6e79dacd86f ("ufs: Add clock initialization support")
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
