Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915630;
	b=s6vW8AQ2Bg8rkltPOPL+z/rpsqWzu/t/y0hFMVSu4YluD5YL8yGuIypB3sgzXnFGYnaE
	 +pZ49hHk3TFkapT8Y86qVu0HZM7BKmbGlYP406ZC4gu9jSEYUMF/U7WAoLXOK4xLO/cNv
	 Ukm9hGmCCK0wnE/aFybTSInkkCH76p1hoZCdG65pOrKJ2jjt5QHahLvuvl1v0zSIvBb4X
	 Dqz399pyxwOfKq66yLoNTxeT2VedcYnozQrZEagLpvKDnZQ+YcBJrdXea1jbO+qDd9l+K
	 /GJDD23u5/bP6hTQri41oKAa0ZJMlhvWh/OJ7A720qrrF1kkGACMhS8BtagEqt2Nr4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915630;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:X-Lms-Return-Path:
	 X-Mailer:References:X-Original-From:Content-Transfer-Encoding:
	 In-Reply-To:To:Cc:Subject:Mime-Version:Date:Content-Type;
	bh=z2Is8lFtQpRV6aVprWk+0YHLkhEPlgo0LxxXmET+rpA=;
	b=X+hTCI6oTGyPZRecRnkOUUW/RdwrW5n70DAbfSdeXTrR9TBDQnOz8LV0lD8sy9EunP8T
	 vaFLnioFmaiR2BVBF7vULCS8J0JJ/FcPOy3CY+fmWYEqB4mXe4i7JCBn+wC3hBEhwxWA2
	 7kGN7bnX+NzIaRl86Ldy+MUhbMGf9qWbHA5hkBO78rez4tdK9CizV43HZHYV7HfAL171Z
	 WpqWGSTJaF/cziNIxPq/VPUaDF6lQtKWt3UdfEApUT9r7G1OCGq+nN9S/ChT01ZIuvqva
	 u82ZOs5UajSOnVRk695o4dAgxSM3PMY7M01e7nyiRaUgo2Mf3Br6zpeaKjcfFq9FUeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=BXze2qMK;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85D6606A334
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 05:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85D6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=BXze2qMK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797915625; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=z2Is8lFtQpRV6aVprWk+0YHLkhEPlgo0LxxXmET+rpA=;
 b=BXze2qMKM7zFz2qa+lC0oilDKFVMzRJJpT0Gf278m3PZuiwa/DuBB5dwDAEnquhzL4d928
 BL6hQJsF4jbVrM8hN7lDsnTw7gdFKX7llieGUcvYgjN5gWmI4gOMkqatszpgWqRAmzD5DC
 OwWIQMozHnD2GLj12LXdh7e0HOvBrv7R5CnKj6pJqZ0PBrAIAB3yEqvX9+6ZQNRFqw9kw7
 G34BLQmbe2HALpVe1+3PVHEFjXKodHhKqa2daJN+OQLFC3gY2mElNGRROz/A1dV0e7r8qt
 B1yc3YEkV2F8IfX+kQ4fA76vcDicq18Pte8flXUkLcSJaNIWCR1tFHgrxldVRw==
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Message-Id: <20261222050019.12262-1-zhujia.zj@bytedance.com>
X-Lms-Return-Path: <lba+26b2a03e7+298e18+vger.kernel.org+zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
References: <20261221140344.4310-1-zhujia.zj@bytedance.com> <f8c05147857a8696b2f3d633e6eb533f48f682cc.camel@redhat.com> <ac08f72a3ae5780afcbe1b2d1363b20535ed902d.camel@redhat.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
In-Reply-To: <ac08f72a3ae5780afcbe1b2d1363b20535ed902d.camel@redhat.com>
To: "Laurence Oberman" <loberman@redhat.com>
Cc: "Sathya Prakash" <sathya.prakash@broadcom.com>, 
	"Sreekanth Reddy" <sreekanth.reddy@broadcom.com>, 
	"Suganath Prabu Subramani" <suganath-prabu.subramani@broadcom.com>, 
	"Ranjan Kumar" <ranjan.kumar@broadcom.com>, 
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K . Petersen" <mkp@kernel.org>, 
	<MPT-FusionLinux.pdl@broadcom.com>, <linux-scsi@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
Subject: Re: [PATCH] scsi: mpt3sas: Fix use-after-free when dead IOC removal races with hotplug
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Date: Tue, 22 Dec 2026 13:00:19 +0800
Content-Type: text/plain; charset=UTF-8

On Mon, 2026-12-21 at 10:45 -0500, Laurence Oberman wrote:
> Hi Jia,
>
> Following up on my earlier mail.
>
> I tested your patch with only the pci_dev and module references,
> passing pdev to the kthread, and the device_is_registered() check.
> The watchdog and remove_host changes were left out. The diff I used
> is below.

Hi Laurence,

Thanks a lot for reproducing this!

Agreed on dropping the watchdog and remove_host changes. It looks like
you might have forgotten to paste the diff here, so I went ahead and
sent out v2 based on your description, along with your Tested-by tag.
Please let me know if anything differs from what you had in mind.

Best regards,
Jia
