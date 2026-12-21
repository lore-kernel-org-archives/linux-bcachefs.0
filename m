Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.220.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869580;
	b=zpwGDJzeDnGtFVgpOHrQDyGumegqNSpKlvjejWGzOGOVTYewdUrYK5cYIhG+ZUpEfIQ8
	 d77LYmLCh8/nMn5KIMAiklAAYgfuu1emkmRwcH38yJIEH9kAaBeszD4J6IcVB7PTwCf8H
	 Cg5xwPvsfH4jsMJx1W/dX9AGTJ9whBp9t5vJqB7TeB0gcgYOa3w/O13+59LiALcQKc/aA
	 y9atHhPVAw+oA9vuiUkA7wLFafVIheVIkd8673DSojMrye3CVw6/gde8v0HUgoKZXEU+w
	 +YhjhNEYGZl85WoC2GtTmGh0wQ3l+bONAvRzgB4tgp6Ylh8szoSdRG5w0cCgSk47W1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869580;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Chemical-Abaft:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-CM-Envelope:X-AuthUser:
	 X-CM-Analysis:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=OKGHPuSrQhJt9LHaM9G9S70IQPGUwgxS8PgLZTPdICM=;
	b=mSSJyvU/st79ypnAVKys/RNv1l2DNRgmoB+F2kybWXAu8746JSI5OGveDBy8VxfcBOdC
	 OcloCex20VtzLuuR19sp6RhhTqEoIgoYK/Q39C28LsD66072MQnf4kZU8dqksNUxNqgkw
	 77+fxTVgOpzR5UUExnj9OJddVw+cRfGVSx4GoOaZ7vyZrd3+QE15wUEbSObMLBwtQ7GQa
	 j4BJhYyRZJ0tKcAk89tfOLdKCOFWUQ1Sexgc+RgAddPoww3kkUb1fJ9/KFNyXLK/4vOym
	 y7uePjvHi8ymNvN//21cydrICaiBK1U1LD3GRsdtSwZTAzp64a/ZuhmhfPadhaB2Chw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ibnewz.com;
	spf=pass smtp.mailfrom=ibnewz.com;
	dkim=pass header.d=ibnewz.com header.i=@ibnewz.com header.a=rsa-sha256 header.s=hostingermail-a header.b=lD8IWROy;
	arc=none smtp.remote-ip=23.83.220.14
Received: from bee.yew.relay.mailchannels.net (bee.yew.relay.mailchannels.net [23.83.220.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBEC606A31A
	for <linux-bcachefs@vger.kernel.org>; Mon, 21 Dec 2026 16:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DBEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ibnewz.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ibnewz.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibnewz.com header.i=@ibnewz.com header.a=rsa-sha256 header.s=hostingermail-a header.b=lD8IWROy
X-Sender-Id: hostingeremail|x-authuser|jonathan@ibnewz.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 9D22F4C0F48
	for <linux-bcachefs@vger.kernel.org>; Mon, 21 Dec 2026 16:12:52 +0000 (UTC)
Received: from fir7.relay.mail.hostinger.com (100-100-243-113.trex-nlb.outbound.svc.cluster.local [100.100.243.113])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id 2D5CA4C2590
	for <linux-bcachefs@vger.kernel.org>; Mon, 21 Dec 2026 16:12:52 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|jonathan@ibnewz.com
X-MC-Relay: Good
X-MailChannels-SenderId: hostingeremail|x-authuser|jonathan@ibnewz.com
X-MailChannels-Auth-Id: hostingeremail
X-Chemical-Abaft: 77906fe938f8625d_1797869572548_129176755
X-MC-Loop-Signature: 1797869572548:2461604605
X-MC-Ingress-Time: 1797869572548
Received: from fir7.relay.mail.hostinger.com (fir7.relay.mail.hostinger.com
 [148.222.54.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.100.243.113 (trex/8.0.2);
	Mon, 21 Dec 2026 16:12:52 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibGludXgtYmNhY2hlZnNAdmdlci5rZXJuZWwub3J
	nIiwidGVuYW50Ijoiam9uYXRoYW49aWJuZXd6LmNvbSIsInhfY3VzdG9tZXIiOiJqb25hdGhhbk
	BpYm5ld3ouY29tIn0=
X-Hostinger-Mail-Id: 5e60b65efd5911f19222bc2411e4c8c0
Received: from smtp.hostinger.com (2a02:4780:3f:2215:0:3a20:8efd:1)
  by smtp.hostinger.com (KumoMTA 2606:4700:90:0:f225:a1af:129b:4ba1) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id 5e60b65efd5911f19222bc2411e4c8c0 for <linux-bcachefs@vger.kernel.org>;
  Mon, 21 Dec 2026 16:12:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibnewz.com;
	s=hostingermail-a; t=1797869570;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=OKGHPuSrQhJt9LHaM9G9S70IQPGUwgxS8PgLZTPdICM=;
	b=lD8IWROySM9rO+vcOng7iDbbBhKJUfq7JRl/TOo2tCstMMBvp6rgDujBSe6APRJaXK4IAp
	PWBB9X8NRH5mazy+/VaCXF5FGYjMaUcsLR7FAGFnPwEUhugF5a7zgF7gM96zX8ezQ/6oqJ
	HsZwkeV++6KNsn5mL/yg8ILmhTctBo/v73ajYDpVtHrHOg8SM7yZJnQGpfjXhTpt22B3yg
	wVnCY1Si+LGZQtnWHphouIvd2uGpsLcMFQP2ue0glD5DzRRnzUJVVqt09/NRf14UrhT9xL
	0o554pxBpUPhxMiNAit5KvcYHhunMIEqLSMOxHTCj/LplM5pdp9pWrWVyAxlCA==
X-CM-Envelope: MS4xfNcDttxl514ov/BDDAsveDCtmH/ndgIldQuoFqknZ0DLC6kgdNp6WzlNJc+wT74LZlG5Jjmcu1u3N5RQFLXFLLprl53DQhoEfxzHkHTNWZZSSrGqZKv9 ioyMoTEGB8JTlGRtoygvMlOn9Gu7vHzTg/9QqtUOcwRRrxuyAeyTXEn6lvno+Vn1mirn3n6lYiQTkIqsGMY90Q8QIdrhGX/uGyEQH1b8eNxksrWfV1dL2WTE Hp4W6n1/25I24HkXImVZIg==
X-AuthUser: jonathan@ibnewz.com
X-CM-Analysis: v=2.4 cv=LrzAyWdc c=1 sm=1 tr=0 ts=6b295002 a=2Vc2bAaLYPlkY1pccFBv+Q==:617 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=_gPhr2Cal9HeobGJ6ZQA:9 a=QEXdDO2ut3YA:10 a=RADZSm3owst0GkL05-i7:22
Received: from ibnewz.com ([2a02:4780:3f:2215:0:3a20:8efd:1])
	by smtp.hostinger.com with ESMTPSA
	id sKQzLAFQKWt+ECEAQpzSiA:T2
	(envelope-from <jonathan@ibnewz.com>)
	for <linux-bcachefs@vger.kernel.org>; Mon, 21 Dec 2026 16:12:50 +0000
Date: Mon, 21 Dec 2026 21:12:49 +0500
From: "Jonathan" <jonathan@ibnewz.com>
To: <linux-bcachefs@vger.kernel.org>
Subject: Your Next Guest Posting Partner
Message-ID: <4aed53cb3b0279615fa0adb6@ibnewz.com>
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

Hello,

If you're outsourcing guest posting or link-building activities, I'd love to be considered as a publishing partner.

I offer placements on quality websites across AI, SaaS, technology, and business niches.

I focus on providing relevant websites, transparent pricing, and smooth publishing coordination.

Can I share my current inventory?

Best
