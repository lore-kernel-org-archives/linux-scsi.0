Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299069;
	b=VLuatdRcBEQqmY6dphk2yiWxnO1KHd74jJGNZ8ff31AEnVnbKZEZCALWUc6qOIMUWN56
	 3NLZrYvEKhhzcQrm42/T24kVLrYrm/cpi1L+HyZFbxSeNZlZ68ehfuZPiGpfSl62wfE8f
	 KqYIyZr3cLESj+mYeiyWIicCRedQkDNkB2XoMmNKPdVUtq221/2ZnpJrR2g5FcmnyK4Gl
	 ZKCAiTqpIk4XJstwVbYu3bvil0I3dV59nWaWx+flYbxukJGr85toQfTqFWI++e/frXzuC
	 223ehrj64WW1AhwI3FCghFAJzJ7C62Vu6QzT6vWNMi9mKly/3uYcnHH1HFhfg9QN0+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Mo6TXu3R9U22BOn5kb3lX1hGjwA2IFpoOqfPZxiP6bI=;
	b=SD0mkhNz6pFOqxyXvNPmfcjo8vaPaVZApCMOR6b3NeeQyP6GakpzLP8ZhRWZtDFEfiJp
	 wiT/mbPHXnQ4lpXyy/bq22Ka4Vw5tIJkkBcgGoKo9snfNuzxZfMBUxvea1vEbFf6G0PeJ
	 uP2/chRPyUoOc+BRqRN7PU97Eu5Q2TdBf6FoE7pQsnRKCLRaHJ3F6hizFq4+fuIg+LHOQ
	 QIf60Dw6RDUeJk878EgnGqVlW92BTxYkFNV026HEAraKxf5asWsttvFbCJc/rwIxvj3uI
	 rXTzEfMEEiFTXT7w2Cwl67+otQPI72gJ/1dS5epTRU9AmwffDPn4ajAEXD41Q9OGuYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CCExv6Md;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE21B606A31A;
	Sat, 26 Dec 2026 15:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE21B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CCExv6Md
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jxRQN0xwDz1XM30r;
	Sat, 26 Dec 2026 15:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798299064; x=1800891065; bh=Mo6TXu3R9U22BOn5kb3lX1hG
	jwA2IFpoOqfPZxiP6bI=; b=CCExv6MdPNRYdyCzyDjmpbp3s+24fTk0O32F59FI
	jXe/JF9rQH0LLsvKEYJzeXU4Tq1NAtOi8AQJoonIGm5GNwdmZrMF6EpWjd20XLWA
	5SK2/UIlLeYi3gXNG5g8Z2sHWqesGq9jUguz94JbFKLaorV1FiLtlMSejENwlGpF
	Ezlvcp1nWKH0GlxYZ4tA1FPgJZHMZwMJhcgGGMLS5D7ZvBVtqWB5MlCqaN1dDxRg
	Qf27MKly2cQxu6RE5q+GPkN1cLs7iKfnA++imAm+5SqH5QJCnWqXOLUwj6cuaFV5
	lnx74yo7CzhfUHG8U7E6DB9Roi3byJc1jKCxY+F3T4mwMw==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id AdCsQvEJV5jd; Sat, 26 Dec 2026 15:31:04 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jxRQH3wJNz1XM30n;
	Sat, 26 Dec 2026 15:31:03 +0000 (UTC)
Message-ID: <a952b7d9-576f-4ec8-a31d-cb26cb5c0a2d@acm.org>
Date: Sat, 26 Dec 2026 07:31:02 -0800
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
Subject: Re: [PATCH 3/4] scsi: ufs: mcq: handle ufshcd_mcq_sq_stop() failure
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>,
 Chanwoo Lee <cw9316.lee@samsung.com>, Dolev Raviv <draviv@codeaurora.org>,
 Sahitya Tummala <quic_stummala@quicinc.com>,
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>,
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>,
 kernel-team@android.com, stable@vger.kernel.org
References: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
 <20261226-b4-ufs-core-fixes-v1-3-489c59519a1e@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226-b4-ufs-core-fixes-v1-3-489c59519a1e@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 08:04:13AM +0000, Andr=C3=A9 Draszik wrote:
 >  out:
 >  	ufshcd_mcq_sq_start(hba, hwq);
 >  	mutex_unlock(&hwq->sq_mutex);
 >  	return ret;

Should ufshcd_mcq_sqe_search() also propagate errors from
ufshcd_mcq_sq_start(), matching ufshcd_mcq_sq_cleanup()? If
ufshcd_mcq_sq_stop() succeeds and the command is not found in the SQ
(ret =3D=3D 0), a timeout in ufshcd_mcq_sq_start() currently goes unrepor=
ted
to ufshcd_mcq_abort(), which will proceed to ufshcd_try_to_abort_task()
even though restarting the SQ failed:

	if (ufshcd_mcq_sq_start(hba, hwq) && !ret)
		ret =3D -ETIMEDOUT;

Keeping the !ret check preserves ret =3D=3D 1 if the command was found so=
 the
caller still logs that message while ufshcd_mcq_sq_start() logs its own
failure.

Thanks,

Bart.
