Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682007;
	b=l0WsJux7oVBrVd9HtcftHqIi76c91lwsal1YjWFcBuhl6h+RzXJxdYHxnvKPzTapH8rP
	 KTEH3GqMusFHaN91tpRL4hNzLUmYCAekNSDhrriGGcSGXVzyMm6I6rUbPugZ1jfSMJEF/
	 b4jcahYuZtVX+wVXmo0J9ftYQNSbcoZn1PJJ84Uv5eGU0myQaH5W7wrQBcHKN/F4Nxt6j
	 ZGdV2cg3K9EPa9GYkmxSOAJNZSB3ug6FjcfXnBAlUQsG67WoivHV455Moui263SFy8wZ2
	 +H5/jYCaCM0oZuNmbWk3uj+RjOxhRgycXMgd3RFx3H7mJ3NK219kzZChso78OhZsrnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FRIggP1YvWWV3rj+5WU1Cj2nMoZrQOSbDSPE/2jMC40=;
	b=tFul093HoiQZ8GhH1vtTuJv44FPGGF2VyZErlLJ1AJ4Ml7c+DrgqjDmJ5g3rtKgpLh/o
	 VoNf3lt18Lgix+9z5ktwLNLl1bQKgpo2RkJM85GmtcAXUuFDHCF1O5Zklnsl+5gXPL+27
	 Md2QW8mDWJAhj9/J+8aEDJ3p+v9lWO2r6Og6eWMtaPLmDExg++tL+d978RRIeQezoqYeo
	 0arNR/U1DCRpIkj/UTBsLc129h61s0moa836BuxJRd+SWBsxblzmE5ksAyJtbNYe/DjuL
	 WuHKPnfiQ7kw4Ja/iZbliFIbxSCSdXg0NRHA/7VXdMPtRwR8UA0tEq6xLX9a4pxOhUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=KLozpRZ6;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677EF606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 01:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=KLozpRZ6
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4k092Z6fvgz1XMYJj;
	Thu, 31 Dec 2026 01:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798682006; x=1801274007; bh=FRIggP1YvWWV3rj+5WU1Cj2n
	MoZrQOSbDSPE/2jMC40=; b=KLozpRZ6XGCxcVMivaYw7lqa2Mm0zvufb+ru55cu
	J7lJI3+hMMkOMOqfsuBTdI4Nfog26abZV5xvBYVwUAZlmwppMC45SYDoybisD9sp
	m9z1S7QzjEt5HRUBLjeZyZhecBlcD+dWXCH2el0Wj+ueYj03wLNihjNSeRAe7Wfa
	l0IVoimftmSSqXBdTcnWH03S6ZXLptfPN5seC6KF9BpNHmvsmlfsJLvlkXvmA9Mk
	MV/cjjbvVpIwLqtReXbZFc4jeNlER92XbV1B/xts+rOwNDeB7y2PEpV7mENJPSOl
	M4msMioBEapu8CdL58pbS7K01mwGM8wG7IQX0kp9QY3THQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id uWfpeG4xIlVL; Thu, 31 Dec 2026 01:53:26 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4k092Z0YSPz1XLwXS;
	Thu, 31 Dec 2026 01:53:26 +0000 (UTC)
Message-ID: <d795b6ff-b65e-4e58-8c33-4277e86cfbb4@acm.org>
Date: Wed, 30 Dec 2026 17:53:22 -0800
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
Subject: Re: [PATCH v2 2/4] scsi: ufs: mcq: handle ufshcd_mcq_sq_stop()
 failure
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: linux-scsi@vger.kernel.org
References: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
 <20261230-b4-ufs-core-fixes-v2-2-7be11f7743e8@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261230-b4-ufs-core-fixes-v2-2-7be11f7743e8@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
