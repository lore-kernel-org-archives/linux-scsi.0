Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358881;
	b=axZ70hN/+oywRLHjOlfTr7TKCFlZPD888VrlXRBbUGziJ2dm8WaopIimd9QiwYYzXSyQ
	 hReNnBrQ3G4GqoeAhZ+6fcXlnm5T3qdS0Z/FqVGLHArFMYK44IjR4xJePzWaC63k671Pm
	 wXiGAES9wo9p2hscoY5keY8Nph9vUh1t8JvbSlTLSDJzbphomBU7NG+yH4qiUJMj4wY0H
	 +IJqO/Vqje7HlBIkpMVGBuAqxHx/1Gvi/9NhDHaHrhuySBiP79FjKxehAZxd1vWP65PaI
	 DZz+s6wbeYU9nkiSq1unxLkhYnZCSNlpxRs4MiPW8rebpEk17zxAljO09YlJNVs1GkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=a8+FnoCzRpW/qHSG7U2d5FFXBkyWDANvVF21MYMvz+w=;
	b=udN24+ym/A1faILD4kayk2ShpHlHg0y7G2ZdXlaY99V7Yh5NfIf7Byuc4oESdpjJa/Za
	 JlJoNj1M6rhRisAZ+ps+CtCHCLarYNTEAWl5J5hjbsJgmEOyOYMFeEdGu6gvBSMuP6YpC
	 jGHQFUS/akybxyNCrrB7QEaWcXZTFSok7hDiqb2Nt+480mxlYtN82Tf2OBOtYx9vvVzjc
	 NawdBO9gQ0bFCJ9SgIavyYM7Tr/aVF7q/5ad1MU8AzLDXlbBNXfev0HxT4sMJUqzvHtQe
	 qL8kvbEwhICptOtojHVFzeSaR4YSnrZPKyRQpn9XZWD6x4oCoLierte51scMkNyD52Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NpMmgsoT;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8A5606A31D;
	Tue, 15 Dec 2026 18:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F8A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NpMmgsoT
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jpljr5F6vz1XMYJp;
	Tue, 15 Dec 2026 18:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797358879; x=1799950880; bh=a8+FnoCzRpW/qHSG7U2d5FFX
	BkyWDANvVF21MYMvz+w=; b=NpMmgsoTwQqiN5A0IXFPdYmKAGODJeV+S+QT/8KV
	KEU+DP4UV9wN4n9ucun8pxiJhs2+xFslwGsrx0nT3LG7/UjPWy0zn3JxVsPZSFFs
	0NIWzIq1Cm+1KF73irU2DCSlcA0jRtDz5U9QAIqy2JIKelSez3VjSat7+9GvedMi
	q+L+qOwgX9PylVBRuo8nVk4CHN9ycvvR7yJYKYea5qTE4zC908zw4UCWpWc3+n8Y
	hyzeFhnDoyH+n/i14LQcS3Nyap+i8mg7TolZF6h9cpnLSbBwkS9r/esQOC6Fjz1y
	fQT3w6fK1F3AynnoQrWz882hxEN2IV7i8gvNycI/VAuH+A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id wcn568fwZ3gF; Tue, 15 Dec 2026 18:21:19 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jpljp6xXfz1XMYJL;
	Tue, 15 Dec 2026 18:21:18 +0000 (UTC)
Message-ID: <1f3b3dfb-c518-4894-a80d-5438edb28677@acm.org>
Date: Tue, 15 Dec 2026 10:21:18 -0800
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
Subject: Re: [PATCH v3] scsi: sd: Fix out-of-bounds accesses in
 cache_type_store()
To: Jiacheng Xu <jiacheng.98@bytedance.com>, linux-scsi@vger.kernel.org
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261215064818.62214-1-jiacheng.98@bytedance.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261215064818.62214-1-jiacheng.98@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 10:48 PM, Jiacheng Xu wrote:
> cache_type_store() caps the MODE SELECT payload length at 64 bytes but
> does not account for its offset into the stack buffer. A MODE SENSE(6)
> response reporting 68 bytes, a four-byte header and no block descriptors
> therefore passes 64 bytes from buffer + 4 to scsi_mode_select(), reading
> four bytes beyond the buffer.

Reviewed-by: Bart Van Assche <bvanassche@acm.org>

