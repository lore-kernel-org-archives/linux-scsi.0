Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606060;
	b=cCIlUJv3QZ6Xr3HkDOJDTSgcTAVwrdZ95ahFW+ah+rZBtFs4TnvmMKVMp7DV/htuZtnU
	 hUhqf5B6QIG9j2NcqYd6aG7kFFPtoc2lAVOuvQ7iyfyP7H+2HtVQAs62FvMamPcyQaeWr
	 LDUWCeksH0nvLDftwM7mi8SaG4bPcxPrtDwnLqWe6RNe5qOXHCtcDYctItATRve5S2FZF
	 x9fzVt0mY0OdLRkK0OD1amqf7p9aXXBp5hKnOlpEEohYiypIGMtzajUyRWRLkBRnbRA1e
	 kruqjew8c4p+TPN44Cr7AoZqYp4XWXU22wSokyQk83QeQ0rxVZRjWerDyVBlv7AG6EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ht4JmMRxNrBNYBJRp/lmUfcFWe6+F5rafKLVoaZxOKY=;
	b=TQU5gNNSUpjf1VmqXDAD82mh3GQw2a7b76v7N3BC8EmAn+GV4Ii9jtfPXwi0TlzOkGsL
	 MB3EC/i27MR5zQcpKZ1B8YUGI8g53bO2KrQEwmSH/um4f55LQ7tq225/hA05JAJmdR6wP
	 lRFhyEWnCavHgev9IwTHP0gXphXJGooMvWXhdwP8oA6airN7dpzvoa23qOfgzCpvxFYFM
	 6lXLh2gKHvSZbdAQuOHTgCcYeyW1sVefXxx+XVMF1/X7LH33hJFq+OyduUVZ2yktGcrXD
	 Ptpjoyu8nUNnTgxbhyu65q9mwwcsnLf7iNXI2Kvi4eqX9iJ6yAmLG7YvsmWAJgf0ZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=LQyT7yHj;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2ECA606A31F;
	Mon,  7 Dec 2026 01:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2ECA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=LQyT7yHj
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jjPJP57hmz1XM5kt;
	Mon,  7 Dec 2026 01:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796606051; x=1799198052; bh=ht4JmMRxNrBNYBJRp/lmUfcF
	We6+F5rafKLVoaZxOKY=; b=LQyT7yHju0sbZ0Psv82R6sfPYTIyle2prPDUmP9e
	lX1se3GVQAk0vtaWlEqP0yp4EvrHQ6ASD7i3T3E4s36vX+tfulrr4CcM+MhOspfD
	7VOFRajO7gzeYjCTtR83uQqU54YKanP3s8Ya0ZeQ5WUjwka7ltn1KkO8ZsqBLipi
	MJ1+t9kupN2aHlVntl720lDHy3EirMW5yrRcYb/1NN1P40gzPvfZJbWScxNcO399
	MJN4CCoeNjv0fuUj9LQrUZN9NzUN8l0KaJcxN9Py3c2a795hm3o06wrkmadz/N/I
	ZHSOCkuu1t3/Eriq48dVSpkiL9YAvp+1a/X3qP+230uhdg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id eUxaGr93y8d2; Mon,  7 Dec 2026 01:14:11 +0000 (UTC)
Received: from [192.168.0.215] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jjPJM1YmCz1XM4Tn;
	Mon,  7 Dec 2026 01:14:11 +0000 (UTC)
Message-ID: <631b98a0-755c-45f2-87f2-a9ba008e9deb@acm.org>
Date: Sun, 6 Dec 2026 17:14:10 -0800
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
Subject: Re: [PATCH v2] scsi: core: Free the tag set after unregistering
 shost_dev
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, linux-scsi@vger.kernel.org,
 Ming Lei <tom.leiming@gmail.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
 Cheng Wen <wencheng@xidian.edu.cn>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>
References: <20261202120443.15341-1-23159100078@stu.xidian.edu.cn>
 <b47251c7-dcc1-41c4-81b0-db03f5e2fcc1@acm.org>
 <20261203024144.22289-1-23159100078@stu.xidian.edu.cn>
 <9388782a-ac9b-48ab-ae76-095e4cb888cc@acm.org>
 <20261204021549.30623-1-23159100078@stu.xidian.edu.cn>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261204021549.30623-1-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 6:15 PM, Shuo Qin wrote:
 > scsi_remove_host() can free the tag set while host_busy is still
 > readable through sysfs. show_host_busy() walks the tag set and can
 > access the tag pointer array concurrently with its release.
 >
 > Drop the host's tag-set reference after unregistering the host
 > devices. Unregistering shost_dev removes host_busy and waits for
 > active callbacks, so the tag set remains valid throughout each read.
 > Keep the completion wait in scsi_remove_host() so that low-level
 > drivers can release resources used by .exit_cmd_priv() after it returns.

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
