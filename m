Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244505;
	b=x43FF9fScFGvEJ0Rns62TcCGFswr/0dxbyI6i69+EaPRZuRSZAtE5LzmfNMUJM26gQHU
	 Raddce7GBj7agMUM6cll1tXnxPoo9im4rIKin5OxBQBou7ezVlxc31FIyDpzjq6i/ZX0i
	 bxnJnMH8wSvSXAxpxQAcE4ACKK/mPM3H4PBy/BZFqGn+bR2RsP5fOLhYCeiye49177HDP
	 BkpX3MmmM4sRcRvYP7Y5ym/uRx/uWvZVSeEeV7R/s2sBw4fRv96ne++VUecLItMPa6KxN
	 giq/OlGurvFk2OzgJqapnN5duy/Pyj2aJRSSNgDoJfh6Py8Zzb6Xk9XKPWyXY6zs8uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244505;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3s0geLEeI3erTnGGQTcVj0br8rRb5bi3yZrBI6il3bo=;
	b=d16HJ3T+MBmFuyYs2VS9x6OeUOJ9tzVVxnRg2podmtpSL4ew4BZ2eSuCxPWqt4BiA7Og
	 EjFzi6cIl2q4TAgrk3szOaTaONwPZ2fjkb71RVuz/tG3POfyeE5PnE6YlD3Wk9noMAUqc
	 aA3BdiI8Riws7dTibhzqioPNArCyPUmEjMEowm0EyUAE+KXIU3X6LFlEO28p06JAMBgVb
	 FrcaadgvxNnuw+ziVQ/asPfrH4z54T3JV9L6PzeEIbEZ6dyWYXs2db28xeR5+bqdkegyy
	 bYsLqvtjYBe/kXYb5mJFUOWbs/gF9Xff8cN6MPMPX/6IG6mhnPrvSHenLqNQ+gMHFdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0RhLb4K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4976606A327;
	Mon, 14 Dec 2026 10:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0RhLb4K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A1371F01565;
	Mon, 14 Dec 2026 10:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244504;
	bh=3s0geLEeI3erTnGGQTcVj0br8rRb5bi3yZrBI6il3bo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l0RhLb4K9fh/s935y8K0cL5u3TsR54bJHQp/3Q8FUaYi9VYUiC75pkxfK53abnJub
	 OIAlK7+FaoeX+JNdqlbAc70haIbbmbzIq9wK7+Fl4XPG2OM3jZnhvqLeEKxj+tnZAz
	 +A7WkHTpHNPcRC42KNjEv1byb22IAILwDOe45IBpy5keJ2NIyBiYdxbj8UCy5x9zcY
	 0iNa8U6q7uIikkDo98lhUxpF7ChrbqFNii6xvq7MFR9cxyJaNJ9Ahhe2azOYHwM6iF
	 0tw0cCpKrNPL3vEI4byQtXBwL721zAJTYN90DPmqYJybraRsfUXv2N2oicLsd92np6
	 QoJuLas+OyiTQ==
Date: Mon, 14 Dec 2026 11:35:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, 
	Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v4] scsi: ufs: dt-bindings: Add compatible for Seca
 SA8787P UFS Host Controller
Message-ID: <20261214-magnetic-supportive-ostrich-5fc7fd@quoll>
References: <89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com>

On Fri, Dec 11, 2026 at 06:29:06PM +0530, Yadu M G wrote:
> Document the UFS host controller on the Qualcomm Seca SA8787P SoC,
> where it is managed by firmware over SCMI and is compatible with the
> SA8255P controller.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
> Seca is a Qualcomm automotive SoC. The Seca SoC and board device

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

