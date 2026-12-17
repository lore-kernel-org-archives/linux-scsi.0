Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524226;
	b=tjr7WjcDyxf77G5M8QCCaNyYQODq1bL4Fxkoxh5/VK3n4scNGekIlHlxa134A6ImtD6G
	 xmakpokqCs/uKHwqre/goQtYvboFy3O4/OlOZh8SBY1+iNTfbvwreciGs/Lf0vIFCnTl6
	 OsZ17KVW8DTHIJBqk22rhEMIRh+4GR8TE8CEin5ZWxuvs7TjymlrW30kA7zopJNmZDa6x
	 Gccc6a9JOb+LPYtzPA5Os+sIwc55cQuAYUeV60IznIVWeWcaMc7xRMlNv6xK771tcmg3+
	 SvRG2/RiJbtypFJ1MLDbRULZwB/bkR1Iy4sd75BaudsKdpJw5Lnby4qlatZVX1Z/uBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qkqzus3aNv6PI0J58LfsUMIWgg8CJfFF177nvaNXDms=;
	b=P6E9I7tubFf0+jeF2fkR9jhb6U+T1VAMnCeNQx+Y8wLkDg54cBlMQwjhOad6qKHeoGly
	 2WUzmZkuDzjRi+GWbFWUBKVxKitcff+Mr8WgN+4wQYG4cRKx5V9hcmMvwtAhdIuKHUtMH
	 ZDDWDCgCH/QCAaBHiXaErmpgN4FDXblq+Yzea8qgFfGcpJXNFhlA1o3JVQy2xSZ3D2rL/
	 PJWvltGJGkPGO+YBhb3VNRQqONQ9+ySRZ59Bpjj1+ejqyNtAFnfn6WMJc049y9EIubhmz
	 JbwBEplaSbuiXXb5f23KUNj+TuZuUsFOKMOAE2jQsSTVDABsHArGb6AnGWJRF5tnCsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=1AXWJ0QP;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38B8606A31D;
	Thu, 17 Dec 2026 16:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=1AXWJ0QP
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jqwsX6P5TzlfcpF;
	Thu, 17 Dec 2026 16:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797524221; x=1800116222; bh=qkqzus3aNv6PI0J58LfsUMIW
	gg8CJfFF177nvaNXDms=; b=1AXWJ0QP4T+UMS5fsD7TaKgbSSAY5Y6I2wnIN89g
	ifry0OuRKYJUPp1qkN+WKepVk0qvjAKbUR4zCNtx3UrPYIjcbSXpJkEM48GfHcVT
	7rGF+h3BqVDKVdlArd9u5eA9/XS3LRIEpRdotDbuV3uWDzOCKbevqYUy/UBq+GBY
	LqXpUaTyInOh0bM8csLgQJpToJ8gjtmCrKlRI5Cc6Wk/w8qzem7tQP7IRd27i7wP
	fTimC1qODgjNvOqYtuefLYaqD5JXrQVJ6+EJSGZOr0xc8IHusTPS0q2MoEiTsoCd
	JuWlS8yAcApcVwoU0SS/Uz8IEA6sdfpA+NA0jhF4podZwA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id bqUHsk6wyHaI; Thu, 17 Dec 2026 16:17:01 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:1926:44f4:594:6e36] (unknown [104.135.182.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jqwsS6603zlfhPN;
	Thu, 17 Dec 2026 16:17:00 +0000 (UTC)
Message-ID: <717f1d24-46d9-44de-b150-0c17999429a7@acm.org>
Date: Thu, 17 Dec 2026 08:17:00 -0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] scsi: ufs: core: Cancel flush recheck in PM error
 recovery
To: Po-Wen Kao <powenkao@google.com>, linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>,
 Randall Huang <huangrandall@google.com>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, stable@vger.kernel.org,
 Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>,
 John Garry <john.garry@linux.dev>, Hyeoncheol Jeong
 <hyenc.jeong@samsung.com>, Asutosh Das <quic_asutoshd@quicinc.com>,
 open list <linux-kernel@vger.kernel.org>
References: <cover.1797408126.git.powenkao@google.com>
 <628677859a671cde550a479fdad27e8a99df5801.1797408126.git.powenkao@google.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <628677859a671cde550a479fdad27e8a99df5801.1797408126.git.powenkao@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 12:47 AM, Brian Kao wrote:
 > +	if (!pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev)) {
 > +		if (hba->dev_info.b_rpm_dev_flush_capable) {
 > +			hba->dev_info.b_rpm_dev_flush_capable = false;
 > +			cancel_delayed_work(&hba->rpm_dev_flush_recheck_work);
 > +		}
 > +	}

Please move this cleanup into the pm_runtime_set_active() success
path in v2 as you mentioned in your reply to sashiko-bot. Even on
v5.10..v7.2 where a failing concurrent resume sets runtime_error on the
W-LUN, it does so only after ufshcd_recover_pm_error() has already
skipped the W-LUN runtime_error branch, so the lockless
!pm_runtime_status_suspended() check still clears
b_rpm_dev_flush_capable and cancels the recheck work while the W-LUN
returns to RPM_SUSPENDED. Gating it on !pm_runtime_set_active() also
avoids clearing the flag if activating the W-LUN fails.

Additionally, please follow the coding style used elsewhere in the
kernel and convert if (a) if (b) ... into if (a && b) ...

Thanks,

Bart.
