Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.216.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622752;
	b=Ni5LQT/LHRyN1vDRLMITZ3xbEiKR7TLuU8cHYoJUiXxq4rum0oOIS+1xZ0HQX7BrVGX9
	 nKRZcDoru1oXKgL6G2pIrR/PNuOAJSCSnFhfZWN4UrEIKC2pTCRNVE8iMRC3mNdGcakcR
	 bA21nP+hVqGzNZDvH5makpSmXfRrHGiTZ+DzX3wD/cui1W/rXyKiqMzuyG36cACn6FWhY
	 1/ymvJ/HDS4o3jOSzeCe2UY5VYtDiOd6/zI2KLXNLG0keBpCFLp8ttXXhz8oyc8t/SLXS
	 AWriRHMLMT7BQY/uuHkDs1LfyVOQZVii4cOgvm2n3jHxOEl1xmcDfk2JdGS0etutQaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622752;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Coil-Versed:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-CM-Analysis:X-AuthUser:
	 X-CM-Envelope:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=74maFeUyufhVJWWR+JBqLvyWScfqP2ULIMtk6Ih9xF4=;
	b=fLx+CgICqB62aj8eaawWaP4Yl9aAbZfvWNXU/6JQ96f4/gz+nIx/8Z3mdyEpFtxJah79
	 MT6yarS2xqDIjO28W4JXsus4c6EDgghRz8o/A6fBYQ7TsuB2WrTIL/TIRnBpf1M/luqLl
	 OeJOHUJYvY5Ad2vtV4TW/IXiIkvXvOcjJ2OXCQdWHFk9rsdDFubqOk5wor1BjZDRsBPex
	 vzkKMnZvOf6cLyJoFTZiRkkvfpg0xXpkDsP43zqGvXd7p0KaTyqdeRHMDeo4hnaBzY/ZN
	 ij9X8tk4ShjoY1WV7OsT0OXDCkZQl9jlYqgvZGA2ZbavjrW32wN+otZihf0qukx5UCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thinkseo.io;
	spf=pass smtp.mailfrom=thinkseo.io;
	dkim=pass header.d=thinkseo.io header.i=@thinkseo.io header.a=rsa-sha256 header.s=hostingermail-a header.b=PtDT8ACB;
	arc=none smtp.remote-ip=23.83.216.40
Received: from cornsilk.pear.relay.mailchannels.net (cornsilk.pear.relay.mailchannels.net [23.83.216.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC105606A32D
	for <linux-bcachefs@vger.kernel.org>; Fri, 18 Dec 2026 19:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC105606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=thinkseo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thinkseo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thinkseo.io header.i=@thinkseo.io header.a=rsa-sha256 header.s=hostingermail-a header.b=PtDT8ACB
X-Sender-Id: hostingeremail|x-authuser|ferdinand@thinkseo.io
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id E7F2C4C1E6F
	for <linux-bcachefs@vger.kernel.org>; Fri, 18 Dec 2026 19:39:03 +0000 (UTC)
Received: from fir8.relay.mail.hostinger.com (100-100-16-211.trex-nlb.outbound.svc.cluster.local [100.100.16.211])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id 74C714C1E89
	for <linux-bcachefs@vger.kernel.org>; Fri, 18 Dec 2026 19:39:03 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|ferdinand@thinkseo.io
X-MC-Relay: Good
X-MailChannels-SenderId: hostingeremail|x-authuser|ferdinand@thinkseo.io
X-MailChannels-Auth-Id: hostingeremail
X-Coil-Versed: 56a7234d2aa38714_1797622743827_2780058842
X-MC-Loop-Signature: 1797622743827:3684767665
X-MC-Ingress-Time: 1797622743827
Received: from fir8.relay.mail.hostinger.com (fir8.relay.mail.hostinger.com
 [148.222.54.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.100.16.211 (trex/8.0.2);
	Fri, 18 Dec 2026 19:39:03 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibGludXgtYmNhY2hlZnNAdmdlci5rZXJuZWwub3J
	nIiwidGVuYW50IjoiZmVyZGluYW5kPXRoaW5rc2VvLmlvIiwieF9jdXN0b21lciI6ImZlcmRpbm
	FuZEB0aGlua3Nlby5pbyJ9
X-Hostinger-Mail-Id: addfaa1ffb1a11f1a912bc2411341cb3
Received: from smtp.hostinger.com (2a02:4780:8:1075:0:3533:8078:1)
  by smtp.hostinger.com (KumoMTA 2606:4700:90:0:f225:a1af:129b:4ba1) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id addfaa1ffb1a11f1a912bc2411341cb3 for <linux-bcachefs@vger.kernel.org>;
  Fri, 18 Dec 2026 19:39:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thinkseo.io;
	s=hostingermail-a; t=1797622742;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=74maFeUyufhVJWWR+JBqLvyWScfqP2ULIMtk6Ih9xF4=;
	b=PtDT8ACBPaWHVQ6JS8Tfz7TGtOotwP7OYrO0IK12V/Z/H+xwf0xxjIsbx9Dr7F+Oj1Lzst
	4W85NelNJvwxh4xCPqzS6N2ec7NQsIdqQiv00nCQl+tU1PdIzPiTqxcWVEBDup1tSgnSkB
	ne8LbO2hjODO7xe35Hbu92KeN4tMlwxOnlHCF/pF1mcbOhUi0EtqPN33498W2W0wirlQHG
	/3maCG4EXBzCQcvH8RkR4nQoUGgfHcymaaAgkmW+ceXZ9hnKcwteTZU/FWFRWaeaauddLU
	9dHDkkmZrRWKKEmx3bpqq5l3YdmQAgC+up1j+aamULm1M8Bi6tp3s01FC03Ttg==
X-CM-Analysis: v=2.4 cv=PJpd+uqC c=1 sm=1 tr=0 ts=6b258bd6 a=wtleEq5BSjpkourmtxrmmA==:617 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=Ga1jfUhhnbayNjzZ4ucA:9 a=QEXdDO2ut3YA:10 a=RADZSm3owst0GkL05-i7:22
X-AuthUser: ferdinand@thinkseo.io
X-CM-Envelope: MS4xfHXTwgPyPcFy2+zo6VLh1oMAuVocAZZt4xDsxdFERCSmcifP+x/VB3KIOP8RPPHEfoPiNZoRYvkUWBVxqywBzR3jvDgvEs569cn8LOmt/jVr546W1vQ9 M5DrRlF3Mu8Gjf0OrFfjf1BIQs98GlU9Pce4kMdOZK4t7LM7F8TMTBr20lKuNAEZIeAmE6I4LP/Ihw9wfbRYI78OsOPDywpyTmj12ClaTqJMoxt8fTJwWNN6 FGYBd2iuVhs+vb3Z+JcUPA==
Received: from thinkseo.io ([2a02:4780:8:1075:0:3533:8078:1])
	by smtp.hostinger.com with ESMTPSA
	id CJR8KNaLJWstSDUABx3Hxg
	(envelope-from <ferdinand@thinkseo.io>)
	for <linux-bcachefs@vger.kernel.org>; Fri, 18 Dec 2026 19:39:02 +0000
Date: Sat, 19 Dec 2026 00:39:02 +0500
From: "Ferdinand" <ferdinand@thinkseo.io>
To: <linux-bcachefs@vger.kernel.org>
Subject: Re: Backlinks that fit your business
Message-ID: <10c462497dce38e4ce220ffe@thinkseo.io>
X-Mailing-List: linux-bcachefs@vger.kernel.org
List-Id: <linux-bcachefs.vger.kernel.org>
List-Post: <mailto:linux-bcachefs@vger.kernel.org>
List-Help: <mailto:linux-bcachefs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcachefs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcachefs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcachefs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
In-Reply-To: <aa1587d583626a930569f6e7@thinkseo.io>
References: <aa1587d583626a930569f6e7@thinkseo.io>

Greetings, a quick follow-up on my message from a few days ago. Are new backlinks on your list for this quarter?
