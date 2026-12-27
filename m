Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410703;
	b=awwSpC4QKQeXM7bOhSSUF5MNi7F9Lo8CNkKjpKHpn/E00vuFZxfVY9b1c5wCJs21EDac
	 74BiUZ6WK6cUd7aIn6JA5Ob/pUwh8GP5SNvI79LCUmTASxzjDFy+EGpo6VAZZ/Qa88XFd
	 x3WsSLlGk/hf7WU0uMPOZbHvhum318GyCg67hSZJ1jC0ymKQTBOgVEnTVNm5Jtrzk9wZ1
	 w3zfTUE1d5E7VQ5NKEbU/i6eLwLADhrOExmWkYAx+K853nGzAAPSCy1SRLvdRAS1STRFr
	 6eXM463Zy8swxCDKiStptf6HjvwGhl/bTwchCv3qjAsifyMlFTpb2eQ6fYKyZAXyYGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410703;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=s5f69RMcpshUW67zdhmGu/OI6Qn3hy9qV05SAHqc9oQ=;
	b=bRAJLFmvIO8ZFlS/qbYQ8ReRF9hhCZnjC1L6Pm4Jz8CbUrC9mtwyR3PAbAiyO3A2F12u
	 Jv5RmEgGD6v3vJWMBFkrWL3CGXxG4oJpsPnrjvC4zDOuvg1mRjCpUpJP9+w4HwhyhS0u0
	 1ULzW7OfyH2ubtUE2RzxFQ9zFjMJSIytMymjQdLqFJ2mDSNTmay7+PGSffIN7usoyznGk
	 wtofmHvg53+qopQy0jsEDD25LF+oRs1NGLoHfCDDrRmwcsyI/td9uT9jQlUDQDKawVq3I
	 WOj0eMzTFT+hG9/j5pPKhIHUo/U4AAl6/5f2pYlKn/ZhSEAxUduZvGovbLBGCJ+9Fmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8SZtwQT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8730606A31F;
	Sun, 27 Dec 2026 22:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8SZtwQT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7F91F000DA;
	Sun, 27 Dec 2026 22:31:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798410703;
	bh=s5f69RMcpshUW67zdhmGu/OI6Qn3hy9qV05SAHqc9oQ=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=a8SZtwQT844yNJS/jJm7XlmlDjcep1DjXbvg7K5eymQSArNqHC15dZLFva3WvNbwx
	 DAwusxskCxoPJrgL2RvKSav2YCJcPkRwXD25v3hAJFM0CUspkjuFDfa2WMIu8pdYkF
	 cBOoaDlLnB0antQ+9eqhD6KEAsbVirWyeR/XGx7euZ8gMxgw+aZ1k6pgp3gW1jm/aM
	 X3v6CZXAKsuJu9ZQJ4yOo0fXZ2mROC12HXAwZGFg9WQyqLz+xckM9MtDAxHdjDo39l
	 W+sJ0ILoMMxFFmVEJ48Iq4+MYNXkQCMmCG4mT/VB9NekDEZZl2oUYPZ0vlo6tyG2TM
	 VttqQavnhXUEw==
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,  "Martin
 K. Petersen" <mkp@kernel.org>,  John Garry <john.garry@linux.dev>,  Jason
 Yan <yanaijie@huawei.com>,  linux-scsi@vger.kernel.org,
  stable@vger.kernel.org,  linux-kernel@vger.kernel.org,  Bin Yu
 <byu@xidian.edu.cn>,  Shuo Qin <23159100078@stu.xidian.edu.cn>
Subject: Re: [PATCH v4] scsi: libsas: Bound the host name copy in
 manufacturer information
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261225023840.179926-1-26031212453@stu.xidian.edu.cn>
Message-ID: <yq1fqvis6d3.fsf@mail.kernel.org>
References: <20261225023840.179926-1-26031212453@stu.xidian.edu.cn>
Date: Sun, 27 Dec 2026 17:31:42 -0500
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


Xincheng,

> The SMP REPORT MANUFACTURER INFORMATION response copies eight bytes
> from the SCSI host template name. If the name is shorter than the
> vendor ID field, memcpy() can read past the end of the string, as
> reported by KASAN.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
