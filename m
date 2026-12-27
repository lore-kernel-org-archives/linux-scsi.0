Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410295;
	b=qhk4y4bPIooWm0jgknp09x2g+dMvFLdSFAZUJYXSVTjrmN3SxcOfKvNoiYVdUdHTWKpU
	 WIEGftu4e8KuJRts8mr18c2S6Mv+ANXuOlAaYf+QkL/dztjB/NuV8Ldfa6opghriGc+BX
	 dzemuJ7Y9NQHJUaY1lEt1CVtnSXCN2Nk0BMrq9DVPavjeVXyCTJoxO/Bde3BK9gu4Vo8Z
	 42HIp3o5fm36EhEHufc8UlG7qhtL/jifkCGXHqhTBP2ndoA9lmTJ+ta5HLQm4DFO+5hfs
	 nT0jjV5UZp1auShl0F6LDUBV4urxl6UoO8HZJbr542dJimzXG35KOsPFuALqe0LOTTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410295;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=cUBK2an8vfGlfxhu19KF2AagqqIiJwEb/Fd85Kh7Qr8=;
	b=rdPR22+3ZVKbY7ForUHdzW3hJ02KvV2kBWwNFvRwLso1bzOhVKb1FCGz/8C/Bxtx/1X6
	 HpzNd8BO9RBdYN4AK0YRms6Lddz7fnCNGqz9UgD0VFjCfptFKxJA09bJwPUHcTLswAFTP
	 T+gx6wbNjnosBmLHop8BWp6r9fbCyeRb0Xs6I7LKrsVDcqvER6zGhuWIFYZWd0G5aDbF1
	 aEXjASgOnZ7qfiW54JjsHpcn9SZeyvjaZup3+6KJ9Cvs9zxnifYdsD+Bd8gPjCxLpMwct
	 X1FBmxuKpzDlbyd0BRpae5cAwQjec4dUu7eEKyN6VL1jnqYQnDS4v94uRxW9QdmHm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UoQV1YOP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA02606A31F
	for <linux-scsi@vger.kernel.org>; Sun, 27 Dec 2026 22:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UoQV1YOP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33B901F000DA;
	Sun, 27 Dec 2026 22:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798410295;
	bh=cUBK2an8vfGlfxhu19KF2AagqqIiJwEb/Fd85Kh7Qr8=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=UoQV1YOPScWfzZftm3dz42ObTf+HvfmsbpbzUG9zKxS1wQ6VRpIzgkopBqX36HvYV
	 79UJh+ULSKTF46Y9+AaNi83Xw9HQReF/EWabIo/ULLRfV/CosGdYAblRfb7IB45VIW
	 Q2Y6Ef0eZ/wvKuO1JZc9h+v9X4u2DxwbFNouqJvYhvvteMkyREFT+s22xybczbMFz4
	 AP8YfPdYmWe4qDcZDatWWptt8JiKRvTZGoNuEQeeYtYDDw9Qg0O6NixTAbE2cdivlm
	 aXJfCXNMD59VDDTHkjPG65CTdyUK5KtSMykfVs8te9vDmPOwM2HANbZWYBVRLk/2Mo
	 dzS3HUB2ElM7Q==
To: Sasha Levin <sashal@kernel.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>,  Anil
 Gurumurthy <anil.gurumurthy@qlogic.com>,  Sudarsana Kalluru
 <sudarsana.kalluru@qlogic.com>,  "Martin K. Petersen" <mkp@kernel.org>,
  linux-scsi@vger.kernel.org
Subject: Re: [PATCH] scsi: bfa: Don't run bfad_im_queuecommand() under the
 host lock
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261219154012.3896074-1-sashal@kernel.org>
Message-ID: <yq1qzf2s6qf.fsf@mail.kernel.org>
References: <20261218164810.3544404-1-sashal@kernel.org>
	<25cf03cfcd4b89d59e301157253a95134894b318.camel@HansenPartnership.com>
	<20261219113622.1532093-1-sashal@kernel.org>
	<5a9c6ae6b1a39df301aa508e4fe5a0e063be86c2.camel@HansenPartnership.com>
	<20261219154012.3896074-1-sashal@kernel.org>
Date: Sun, 27 Dec 2026 17:24:54 -0500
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


Sasha,

> On Sat, Dec 19, 2026 at 10:36:09AM -0500, James Bottomley wrote:
>> Of course, the other possibility is no-one cares because no-one's
>> really running this card (which was last produced in 2013), so perhaps
>> the better course would be to remove it.
>
> Fair enough, that's not a risk worth taking for a card nobody seems to
> run.
>
> How about making SCSI_BFA_FC depend on BROKEN first? If anyone still
> uses it they'll notice and speak up, and if nobody does it can be
> removed a release or two later.

I am all for retiring this. BROKEN is a good first step.

-- 
Martin K. Petersen
