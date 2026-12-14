Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239271;
	b=vwCDVfkNz1Vd4uA7zBuWmeE62gImVn13Hws64d3ZuTlZUbpCpHqSGsqJhrIqDRtp4GCh
	 TS5PYMnQimDdNGTNWqygS3aIkIqQAVYGNXu0NI06ssfxNtHWnFuzWd9cerEmgclmnMic5
	 CkMCH7+80BMr9y0GIrCA3iVnRTZep/A9vcJxhSPyJBdNa8C4K/NMS14KaOYS+qsJW2I1S
	 LQPvqiEcxbSfn8vpOZnGOCGEoQ3zWsW1f494PykSVhU003jxDQvctm/oZ415FrkcqOorm
	 KMxfTNSAFQxl4zlSBqzDOX6ojla3TMXeaAvhU7uPk6Pgt+6EwPs5Zzc3Q1oLIdvIReg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239271;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pRdlC5rCzdb46C+MhJXpZTchJzhTHCQWlsyjKuG0tNU=;
	b=1twGXt0nB3CiLVUC63exQBfiYFtYge8ipt52pCtKw2vr55Nu0Mk0ZV5UloD3nm2VYstB
	 XsHY+LdnoyNdXRkD2fmU7QT0vQslhAHdZ9sOhDHFH9KigELa9F7BqPu0wWBBDomI6zKkh
	 t6i/Lc9gXrRoD+qMPFrCU9EhlYihfIegIXAKeJ3PpnmUFIrBVytxFHYiP5dLv/wh7ZN4j
	 z7E88W1OddprCYzCqdA+9spHDb0hbo2WxNSiuIotBq9U1FuUL5IvzFmpnMYdQhmQ1Js0m
	 QKrpy8NWpY9ZSVJe5aMvja+zkEO8devXNmoyGEvLvNAsU5PuZzNfT4S1UoC6ZHvO38g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpBI7qmf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5C9606A327;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpBI7qmf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41D541F01565;
	Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239270;
	bh=pRdlC5rCzdb46C+MhJXpZTchJzhTHCQWlsyjKuG0tNU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VpBI7qmf6FHNjb5gMzt5l1t3d7TuRAC+2Kvo2Sbm10FSWrE6+B3vxM3h8lGnGPk9w
	 KxHvjrjA+aRN2rxNPE8Ar8gY1bR9S+NiSNwJrGbPGE6DNiOkQacnhfccT36/9qnNXG
	 QD4f0Wc4o2gr+njK8bt5Htoat1yihreUSNgiPC2qbP4cjgGY13AaFtfrhNOrrmny+e
	 eJ8PVpIo1Bi7YM/GpwINk32Tf7RPP3w3PHpJlakXHLWpaO5oCnaOwlRFBkqRgMJrUW
	 jfilAcmRAHV4hD0AvgpWDs4v7pyk9dB1sSFleMW8/z4kAUglWSSXdNfQ65qZOC6QoV
	 eKeLKx8iwP1cg==
Date: Mon, 14 Dec 2026 10:07:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Jack Wang <jinpu.wang@cloud.ionos.com>, 
	linux-kernel@vger.kernel.org, "Martin K. Petersen" <mkp@kernel.org>, 
	linux-scsi@vger.kernel.org
Subject: Re: [PATCH] scsi: pm8001: register IRQs after the CCB table is
 allocated
Message-ID: <20261214-rustling-tarsier-of-merriment-bcef36@quoll>
References: <20261214082929.2497433-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082929.2497433-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:29 +0800, Yuanfu Xie wrote:
> pm8001_alloc() requests the interrupt handlers before the queue locks
> are initialized, and pm8001_pci_probe() does so long before
> chip_init() and pm8001_init_ccb_tag() allocate the CCB table.  An
> interrupt in that window, on the shared INTx line or from a stale
> MSI-X vector, runs process_oq() on an uninitialized oq_lock and can
> queue IO_FATAL_ERROR work that dereferences the still-NULL ccb_info.
> 
> Split the MSI-X vector setup, which pm8001_alloc() needs to size the
> queues, from handler registration, and request the handlers in
> pm8001_pci_probe() after pm8001_init_ccb_tag() succeeded.
> 
> Fixes: 05c6c029a44d ("scsi: pm80xx: Increase number of supported queues")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested (default and W=1) with the patch on v7.3
> (c03c1a14507d); the patched object builds without new warnings.  The
> patch applies to v7.4-rc6 (292ac9b693fa) and to the master snapshot
> b3b75d4f18c4.  Runtime testing was not possible: the shared test kernel
> has no libsas, and there is no PMC-Sierra adapter or MPI model.  The
> resume path still goes through the combined setup-and-register helper.
> checkpatch --strict is clean.
> 
>  drivers/scsi/pm8001/pm8001_init.c | 51 +++++++++++++++++++++++++++++++------
>  1 file changed, 43 insertions(+), 8 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




