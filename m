Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239271;
	b=Lvd+n92yYm748mw6OHY3Y7TvihyYT0TLbFAN67V0QgivlAx8IIf81a3V9MmjDArihXc0
	 soOF6gylzntCKDyFI38kE21llPz0/h0eTdQ85gmxYqeZVlzbsGnTxtWL0ISBdLO5TzWvI
	 EXHUSOTorQC7eamyzffvVY4PeFownWnBI53fcnLdG+gQySob0IkG4yraM24ZDmS9DwRva
	 xICr9feBa0g8mQAkqGKQ8A5KBOsSaDu1h0tanRMHFv7ZzI3rgncZRst8VkGQmlEAYz4ky
	 poLkW0vHmOlODbqt9fBnvybmQTXpTbCxcTQQT75FOfpKr7sGh47lprG483ZbaWghRng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239271;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ONZ63O8ShoJLAWIb2KDU3ga25QBKtz+rygtvlKl4B1g=;
	b=sSDrZN9+AxrT5h4OkM7Na4USi2ZSV6/+0Nj9yuYJ0+osT/l2edJTOALvx4mJj0gStPWL
	 XBg0IQabYHW0y5VoiuVCO1odgWVlOvr1iJPLtrH4jVH5+DuE0E1l7ieu9IwmcMEKaTLyq
	 2A4Um90BrXj6E7j1H4utgpNxWjSemngaGzm59rlJl+vF0WjRrPHlIgJeYp3UohqVCxKod
	 M0c6+3lV+xC8IukWvymibh0w5SSA/2lJYebF+WRQPoVfRbdsutc+X1gmV3Mx46kVZDBV3
	 EOZeQ9LYlxlKvETbly9TwA2Ozl4ZwvqhTwSSwFjKDsjxGN5EZpVxWK1g4z67qfk53RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8DRZqxT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6CF606A32C;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8DRZqxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3331F01564;
	Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239270;
	bh=ONZ63O8ShoJLAWIb2KDU3ga25QBKtz+rygtvlKl4B1g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g8DRZqxTwl3XpIZ4qUlcUyTWcX5A6R/o/ihJKxzTxTgmadQqhv/fO+80kp1+NoGKO
	 6xldB7XOGhVFIrmg+AW+nLkQFWLOaXxYz4nNdLhnG4F90Og20/MI2wWmjZlvwfQPjC
	 dg42QTp1CdNS5/O6OYFJ1DR/p0/jYC5BdNilBtPLBJjluHt4cwQ7PbSd7hiWaAPVoQ
	 xwcZTYv9Ma97+iqFTS9Y5ajkszb2yhqKmr3riEJOAz7NykQjRcQfQF9VTN0vFuO3L4
	 i1/ECX14hXF+FCiaJwNzFoCIOu/dflXYVse4tcVcDo757qHvGK740dBpwWz+1lZae2
	 n4PDRuKxUkybg==
Date: Mon, 14 Dec 2026 10:07:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Tyrel Datwyler <tyreld@linux.ibm.com>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, linux-scsi@vger.kernel.org, 
	"Martin K. Petersen" <mkp@kernel.org>
Subject: Re: [PATCH] scsi: ibmvscsi: init event pool before registering the
 CRQ
Message-ID: <20261214-hungry-earwig-of-pizza-3d25a2@quoll>
References: <20261214082945.2497672-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082945.2497672-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:45 +0800, Yuanfu Xie wrote:
> ibmvscsi_probe() registers the CRQ and enables its interrupt in
> ibmvscsi_init_crq_queue() before initialize_event_pool() allocates the
> event pool.  The VIOS partner may send VIOSRP_CRQ_INIT as soon as the
> interrupt is enabled; the tasklet then runs init_adapter() and
> send_mad_adapter_info(), which find the zeroed pool and hit
> BUG_ON(!evt_struct) or dereference pool->events before it is allocated.
> Allocate the event pool before the CRQ is registered, and release it on
> the later failure paths.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Cross-compile-tested for ppc64le on v7.3 (c03c1a14507d) with the
> default and W=1 configurations: no new warnings.  The patch applies
> cleanly to v7.4-rc6 (292ac9b693fa).  Not runtime-tested: triggering
> needs a PowerVM/VIOS partner that sends VIOSRP_CRQ_INIT right after
> the CRQ is registered.
> 
>  drivers/scsi/ibmvscsi/ibmvscsi.c | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)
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




