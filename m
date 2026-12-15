Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304203;
	b=oFrahZUDjfv9a3/1IsIFq8Bq29NiI8V9iIp5ODGpCE+8AM0o36n+FUaiJF6VnJSVR78e
	 wlFCkDzTpu/WDJsk5anBz40tCo3kzu0BiLN0TFb1VdXPnDR/GpwsBa6qoE8sX7lYq+/lr
	 N6C3qMtRznoY35TtRLJo69Qisq+zCts3qbu7oZhxJW3PZrOvExhe4eNx05MYtckabd3ZG
	 lNAvICQMw76vTl70gWODpBRZbxJd+qY94LSCqlIvrO6zDloDKrHh/XMzpXjC1egC4Xre3
	 3/HJLKEDq6p8MJsdLTkGhSzyWnEoWPsVJb27stcbinwCg3qd81oNlw/yxn5vpqJJNHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304203;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=blzrly/Jt9nLMfMWjqTbqbfnAer1dyXFmxMPIPR78mc=;
	b=D2VKDlBjC/eMxm+sXtpJuN4lyH/vI4QABEpcNSMouTXLU3pQlmkNW/jw91cSUuQs4470
	 T27URIlu7cdsiEaw6ARXlhykcI4J/JEeMOEI6CKGJLnJ4p7aUewlIJX18bexRIX/2pxSA
	 tdSUD6/cCh1yGuchpPiR2HA82Z8cs6nLk9l2eNIsFIbQqQB/AzSTi9HBpWH6yJUEPCPKC
	 0tg/SeZQOQOcHqJRIBcZJEY18DLMQFj6lR8e+oPwfMT4ZRioOCJOz1gi48kn1XrkaFlUC
	 g3LketJaieC+G4FrlrzW3vfoa6zT28toA1iUPNwV/xk1trzlbOX8QNx7NtdVeVb1TxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtY+n5wt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0148606A322;
	Tue, 15 Dec 2026 03:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtY+n5wt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F0921F01565;
	Tue, 15 Dec 2026 03:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304202;
	bh=blzrly/Jt9nLMfMWjqTbqbfnAer1dyXFmxMPIPR78mc=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=PtY+n5wtuT1o7ydyuo5CIRf1apM7gAo4+qIiNCljfNrU5Rr1s7sJqsaZoDd2vka1L
	 7TLdvdaXUZFlJOX92rsuGntbU/1TIzAomskpdpztleBl7JOcaulaf4KH18WTUcJdOe
	 5+aEHswiiI8oULgoY4teaUXiGGwlm1y21AYMQXFjBjGJOa/VJHOcRFvRu5sI7wz8s5
	 4hnV1AVMct7YaX+1e8D147DCmyqAO287HSUVu6GZSS3IqmuIcC6IoUIHxtCp1/ezgK
	 w+R1HQ9zcSucNtMeZ6SalOnaCrt18Gf1yGQMWpPsHOugyjK3rAh9QiCGvk5IMGaRty
	 KhjPjolEBa1cw==
To: Nick Spooner <nicholas.spooner@seagate.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,  "James E . J . Bottomley"
 <James.Bottomley@HansenPartnership.com>,  linux-scsi@vger.kernel.org,
  Damien Le Moal <dlemoal@kernel.org>,  Niklas Cassel <cassel@kernel.org>,
  Hannes Reinecke <hare@suse.de>,  linux-ide@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH] scsi: core: Fix cdl_enable sysfs write reporting
 success on failure
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261209181739.10532-1-nicholas.spooner@seagate.com>
Message-ID: <yq1qzfj6xz4.fsf@mail.kernel.org>
References: <20261209181739.10532-1-nicholas.spooner@seagate.com>
Date: Mon, 14 Dec 2026 22:10:01 -0500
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


Nick,

> When the MODE SELECT command issued by scsi_cdl_enable() fails with a
> SCSI error, scsi_mode_select() still returns a positive SCSI result
> value and scsi_cdl_enable() passes it back to the caller unchanged.
> The positive SCSI result ends up being reported to user space as the
> number of bytes written since sdev_store_cdl_enable() returns any
> non-zero value it gets from scsi_cdl_enable(). Therefore, the write
> appears to succeed even though the CDL state of the device was not
> changed.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
