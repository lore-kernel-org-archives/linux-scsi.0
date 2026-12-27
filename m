Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405231;
	b=nQsyJnc/sCf9stPVuikztRWDVfrrnMSClj3Um2m8rkq6WQ1ZYIvg5zm7RZpR6g5UOA96
	 EQkU5heE8CpQgxhPLE8fWqKGTIaiy5eECAuJbwk/qqUC1hgEn7EOD1dLYb2QzLpWiOcTm
	 OeVqtYUVhShfBtYIEp9H0mmz9oVytaAgGIlDj9n8ll28s2V7M+fP1pil+Quz3QiX5UveG
	 EfMRO70va3dBwLT5yge6JYSmG8KilZ/SPO5zn3er2mbhiUmPf3ltCv9ILONWxbR+hT/J+
	 gLvvfZojE1YpLNGYUTZUKO6LzB/MYR2bTws+cn2wxh3VxMdsipZoLjIVdM18uGE86OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405231;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=DuMbV8PBJZ0wbl9o6SQf6kxqwiOZ4+9TAZi87CUrPIU=;
	b=CJMfxvT2exiAXnaleo3wTtv2Qbr8YSTeWh77gb4JVRz2Ok+g9F80ApNrtcWsxvhy1wPR
	 qKvb+sFUJNR+HFPEkrpD1mn9WP0IOIf82+Qdm1zN6Uq152K+Xrwa6BN8InoQlFhOGzQuv
	 ldD96akLkfTeHYD0pd02nEW7stEc2a9xLE+QbTp6zwg1uDcOIKB6nQF2DGglFiagw9xyo
	 VpLJ8kMXX7X0JMZV3ITuD9tGTALPTToBzAg2tfNqQ0xfo1jRH46iOpDHLb+TkNkll1TNM
	 CwjpEwXGJp9b9AJnCtPuL3Ntyl+aSG2XoadDj6cWYwFu8SCtdeeCx7g/uY2P0nehUiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NY0aLfLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB22606A31F;
	Sun, 27 Dec 2026 21:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NY0aLfLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543471F000D9;
	Sun, 27 Dec 2026 21:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798405231;
	bh=DuMbV8PBJZ0wbl9o6SQf6kxqwiOZ4+9TAZi87CUrPIU=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=NY0aLfLNgcXHt4/MIWvcpc06jVjkzsge/u/OpAKsO6mDmz+REYKlVA/Bu2EwwW4IE
	 uhqh8iM5NgOpogKALa63bExGAuhLnaK00Ow/Ya9t3dmOMsYUu9+KClMFb+Km2yG7nh
	 EXdm8Kld+RrgLjnqmloOVyh7h0RDKcqHxI0JXa9aVU2rPhQGbW/RnMhnLn9cwMWQaL
	 FB1auxDbOFIlfWv4VjAxlyOKETve8sPK4+t7J3gIH2tXlSP+1sKA2eEHZbSWdSJiTr
	 BWUHbI1BV4RtJOzbprmqO7dS+kDPge7mNtVY7FZV9gspGjVuTxUUinCApgMPjMCWCj
	 i43oK8Ar+Xg2g==
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Lee Duncan <lduncan@suse.com>,  Chris Leech <cleech@redhat.com>,  Mike
 Christie <michael.christie@oracle.com>,  "Martin K . Petersen"
 <mkp@kernel.org>,  "James E . J . Bottomley"
 <James.Bottomley@HansenPartnership.com>,  open-iscsi@googlegroups.com,
  linux-scsi@vger.kernel.org,  linux-kernel@vger.kernel.org,  Praneeth
 Balasubramanian <praneeth@ucsb.edu>,  stable@vger.kernel.org
Subject: Re: [PATCH v2] scsi: iscsi_tcp: Take sk_callback_lock in the recv work
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261125193826.3466197-1-praneethb2002@gmail.com>
Message-ID: <yq1o6a6v3qb.fsf@mail.kernel.org>
References: <4fc02402-4ab3-42d0-8dbf-d0a36a125e43@oracle.com>
	<20261125193826.3466197-1-praneethb2002@gmail.com>
Date: Sun, 27 Dec 2026 16:00:30 -0500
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


Praneeth,

> Take sk_callback_lock with read_lock_bh() in the recv work, as
> iscsi_sw_tcp_data_ready() does. The receive path then runs with BHs
> disabled, as it does from softirq, and is skipped once sk_user_data
> has been cleared.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
