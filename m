Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523216;
	b=av1LD2sseQjAJhKz8zMSI2AuO0GbBwttt4KyWh3DcIbS/8PMikSBbD3T0WTqLazov1rE
	 kVnvyvn0jM2AbZYtQ7klQEsOle5Le8TVE8+BbO8UAcyTI4m5qGDPrbysA4O8k37f6/7Ce
	 DBhsHcgiK3OOxhMpwignCN6W8IcdJbmMoMIyFlu9jnTBUzrd9EBQpymOjg8w5EDO2zbmu
	 rPgkwxGTlOj3FvCDvWO3bDbd+F9LGnCaNmu+OdCMr1sjktZSBRn2aztOO1zG09C5BzXsN
	 DE8Ba8b0qxHaB44bR2vb1SOvHYBMDKt6uTXHGTuCBp+ZESTzi+MK8kUCkBCS95voKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523216;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=03LqtU1bTogQgtMN0E2Uh0PeutKsevpNEsZdAlxjiAY=;
	b=u0wTH+Xe4GTT8NwqgaJfym8B7E4s9q+YmGkJm79pUNLhPoif2Z2kkMdOVHxZMo3GpvW5
	 fULoiUvtQZ+eDU1UNmr77uAr4a0Sh3OD0wVfZpfd85zuMmRGC4suw5oD0tpkRKt9xpQmI
	 4LkAv4ZIjJX67ggaPS7ceBL5HTLqSNQsuInYw71MmwQtvMit6M3pBIpM9x4C9HvHKHQX4
	 QVHCEmLiIr28HoSAMviT+wEfcTMEestHcwyRFp8zfldn9hp5jZ49Eb5d3jm060TNImzZS
	 mtZKPkH6FTgEjqFCcucInMszqpVEKF5oRQbp6Ptk2kax3XwxUFYEgScWWpWeFXjR4WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkZp8v63;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C96606A31F;
	Sun,  6 Dec 2026 02:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkZp8v63
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE1F1F0092B;
	Sun,  6 Dec 2026 02:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796523216;
	bh=03LqtU1bTogQgtMN0E2Uh0PeutKsevpNEsZdAlxjiAY=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=SkZp8v63UXUFxBi1eRnKe/u6TRLygdbVaHjY9bGQwtjVkVLNE5Fkg9VUZ07GRmQ+9
	 N6PiY242zcjifB01CYuO70Wd58MbI5qI4e06O1t9YDAsSnYYaB0dENogOKNG+He9Br
	 WbuzqzJyie6zaj7MRaLIjbeRuERoJuRWYjEcn8UZdbn0LkizVf6qxOw2LFlZjbcbg4
	 OHJ1Nb1JhsUL5TeD8Nwh7/PCY2nYksfYnu/2BU9kNNQOv7UnhMBlnN0CNBPkHJIpNg
	 cnIFedRFv4Is2urZ7UJ1Q613MQRUiUK37w6Oe9G3eCFYifFnJ0sy7jp7ev8BXvoETL
	 aFnYFj0kLsohg==
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>,  Mike Christie
 <michael.christie@oracle.com>,  target-devel@vger.kernel.org,
  linux-scsi@vger.kernel.org
Subject: Re: [PATCH v2 scsi-fixes] scsi: target: iscsi: Fix the Discovery
 session opcode check
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261129001752.78860-1-bugs@stellman-greene.com>
Message-ID: <yq14icrdum5.fsf@mail.kernel.org>
References: <20261128191735.30260-1-bugs@stellman-greene.com>
	<20261129001752.78860-1-bugs@stellman-greene.com>
Date: Sat, 05 Dec 2026 21:13:34 -0500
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


Andrew,

> RFC 7143 section 4.3 limits a Discovery session to Text and Logout
> requests. The TCP and cxgbit receive loops check this with bit tests,
> which pass any opcode with bit 0x04 set, so a Data-Out PDU (0x05) sent
> in a Discovery session passes the check and reaches the Data-Out
> handler.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
