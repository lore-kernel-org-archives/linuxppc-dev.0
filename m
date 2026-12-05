Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA58606A322
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 15:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hol6SN+Q
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhXQ817G9z2yHD;
	Sun, 06 Dec 2026 02:31:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796452553;
	cv=none; b=EpghblzHGYhAcSvGY1teHu4ZpShfBTCdA5JALIq5C24NKCHLZVbfvJegdvx3zfGXT0Y6Uw8cZWJXOBMZTazyCQM7vBrKaXSce20KYAnv9yiBxM5HYGKogGzcU/I4Hr5ayV45euvV35FkA+4wjfq0JifqlIdFwLIe6N2Lfa+OSQRIlFDG4RuOn55WlsVc3mopIeAgzZ3ov5iqVKZ6lkLl2j+KUWvQo2HkURDDqfIC0tk+G/0g3hrlgmCauUSbntxndJ7/FV7DGqHBbq6fjup0V4oyYNPPmu0ETEJjLfL82DZ5F/T8kcHMEFkEAQGSQiWWKYdGz4Zs9Mpn2FQ1JW55Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796452553; c=relaxed/relaxed;
	bh=VU95cFkSAn69TuDw0TbCdkBN67NMzMRSRJdSDSIjX+Q=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=Nt6dbaZcx/4i9FnSyNiI5kUTda7T4te6hKlq5DU5uNK5hd3XvVrxqwwLbVni5C9fJSg3DTHqG1KmoGczLu9dnEg5O8Qd63xJIaKjKikEwcxy9KJwBG8OV1GMIw1LDt6XTLwBUGmhf353wC/vKsefxp5Fi36xkLMR22Z37mKVGULeGha+uiXFjVjeD/+x04UrcX40zJ3OTTSPx2Bkk/4EjXVa4dtaxUbURIYHq3dC98MGTDI+t1cLu0Nn/q5T8UbRSN5MjjKES2+ARDuupnsXRduNy0ZK043D3yTxFU5xvhMQjQk6qBIN23uWLlwdc/qXkDs3vzGk4K5+UaEEG23PbQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hol6SN+Q; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132d; helo=mail-dy1-x132d.google.com; envelope-from=praneethb2002@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hol6SN+Q;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132d; helo=mail-dy1-x132d.google.com; envelope-from=praneethb2002@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132d.google.com (mail-dy1-x132d.google.com [IPv6:2607:f8b0:4864:20::132d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhJXR2Sq4z2xwP
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 17:35:50 +1100 (AEDT)
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38190551625so2013392eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 22:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452548; x=1797057348; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU95cFkSAn69TuDw0TbCdkBN67NMzMRSRJdSDSIjX+Q=;
        b=hol6SN+QDucvYCH5B0GwBZ8hCGVKTH/2uZxYJb62c+RTqFTwoB7lWingOjjIyOnq4X
         BnedAhIyXMxSTEFey3ATc3NS3mklJtF6J+rP5R2yv+IEuNvBy6lEbXCGKUIEViWL5LTN
         7F1+PzCQhQWHxP66YpdsQ50yYWJfiTqqB4pkmUukhU3yMVo2GAtzStQw1zMwapzfXCxs
         9UVDcbxnlftLvohMzZlk130uyEb0lQ5oE9IvzSLeKDrbRl3UlRAB7reK/NrusgQOTJNm
         KNPMahuD0m/9ZAy07kt07zwu4EfV2NJB6ljJXXeVEXgf2BFdU1RwZ7VlGuD7j34A1jsf
         xE1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452548; x=1797057348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU95cFkSAn69TuDw0TbCdkBN67NMzMRSRJdSDSIjX+Q=;
        b=vd9wDQbzbXEZjHUEN/kiEoRaeagawlDbsLFAchEO30MkR11tDcqiUdivOaG17Y6+ty
         o/bENnRc+Wg4QoUj8NXWUkR9IIkTT02kgcHJ1US2K4OTMqk+qjPsz/n20zd6ourZTK+a
         xq+iMo5bMr8SbexFCxIFxzjUEF9FXZjUEkGn2CR/u5BW4mjikKmJoEcUj8KI0MQp3su1
         gx8BJlFp9HDTdn0VP6E6myfdXUMUk9iA8NfvGcdlO7vZNqyWuRx4o1qypB5NntqfK/mE
         xXK3qYtOPHsXqMjqterdj+EBxuM+poxis4ugTlfKSomc0bJ+uv0mhb+JylXYmmDaYlaM
         Rtzg==
X-Forwarded-Encrypted: i=1; AL+hErHfC/nAWLnA8Vw6zf9ZGsCvvXCABYFndBun/hGSCs8uL/L95/6oLjWssKlnFrmF97CwUe38EgGT3mObPYs=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEnW2r3ahHekLfIGLjehQYhhtdcJGcI/9ezONOLG8bO76/iDW8I
	Roq4oXkwG8CXVlbXT20/pRR6+V7xDYpjR/suegRdIoYj8zWuyhkJJUcE
X-Gm-Gg: AZFdTZfUU19iYjfmSgV4dMYPJK6yFQTfW90oYxRVSIggXkSldCGdb8xdmFD1zfONGwI
	PAci+MHbL40XiVbbRhPXCfZxuGX7eFyxdtfevJZiwXy0xTK/qVyftz/JAWnvX7R2DcwTkBDBSOv
	Q9RBNkw3rIRFpr8AMnBjM6d1+0yBO/Qdgxc/Y/SuCWckM6WrsJ+oW1GFsGt9p8FFXwZhzeisw6s
	isdT5bo4ya6zFipoTCxYoDypo2obMjJSofKyAKGzle935x00zZu389d1Agg6IiifqIoS73ykZci
	AjvdH6FTWcNA3Bvjjpxxo4Ea8+qwc34BQU+Sv9rcaxKzRIiIeC7/KHMWrRuy4SLEKvJvintP/MQ
	veOysAe09JXpK3Wl9fLzRAfJsVJasXAriv+asaQi8ZYq9Q0XZxd3jjtm4m/DuvD82gfqnDzJfSP
	S+8wOP7V4hsV0N/V2TntXJ6sVQlX172Do10JFGDC9oWwKRXg3GS5vVtUNXHGQezAtY3FA+OkCmp
	NbDGvudh8ZsE3ZXOLQ/nk/9dbiTNbBGrJ71CuHiCxKUdL31ryhSgZiuOGbUuUqkRRUzY5oVtDvh
	j4fcwYd1w5xm0H1qe9rpZwlwIG3FhwLpjVAy4TcuaQFazUesVVih9TdCMxxgqlOLxiw=
X-Received: by 2002:a05:7301:5158:b0:386:f868:8caf with SMTP id 5a478bee46e88-3875216043dmr3461551eec.8.1796452547855;
        Fri, 04 Dec 2026 22:35:47 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm20884183eec.7.2026.12.04.22.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:47 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH 1/4] tty: hvsi: fix stack overread in hvsi_version_respond()
Date: Fri,  4 Dec 2026 22:35:33 -0800
Message-Id: <20261205063536.2519566-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063536.2519566-1-praneethb2002@gmail.com>
References: <20261205063536.2519566-1-praneethb2002@gmail.com>
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hvc_put_chars() always loads two unsigned long words from the buffer,
16 bytes in total, whatever count its caller passes. Its comment says
the buffer must be at least 16 bytes. hvsi_version_respond() passes a
struct hvsi_query_response, which is only 12 bytes. The load of the
second word reads 4 bytes past the end of the stack object. This
happens on every HVSI handshake, when the port answers the version
query of the service processor.

Copy the packet into a zeroed, aligned 16 byte buffer and pass that to
hvc_put_chars(). The 4 bytes after the packet are then zero instead of
stack contents. The count stays packet.hdr.len, so the service
processor sees the same bytes as before.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig;
    powerpc pseries_defconfig), clang 23. checkpatch.pl is clean. Not
    runtime-tested, and there is no reproducer. I do not have this hardware.

 drivers/tty/hvc/hvsi.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/hvc/hvsi.c b/drivers/tty/hvc/hvsi.c
index a94068bce76f..ec91ee42ad8c 100644
--- a/drivers/tty/hvc/hvsi.c
+++ b/drivers/tty/hvc/hvsi.c
@@ -279,7 +279,9 @@ static void hvsi_recv_response(struct hvsi_struct *hp, uint8_t *packet)
 /* respond to service processor's version query */
 static int hvsi_version_respond(struct hvsi_struct *hp, uint16_t query_seqno)
 {
-	struct hvsi_query_response packet __ALIGNED__;
+	struct hvsi_query_response packet;
+	/* hvc_put_chars() reads 16 bytes even if count is smaller. */
+	uint8_t buf[16] __ALIGNED__ = {};
 	int wrote;
 
 	packet.hdr.type = VS_QUERY_RESPONSE_PACKET_HEADER;
@@ -292,7 +294,8 @@ static int hvsi_version_respond(struct hvsi_struct *hp, uint16_t query_seqno)
 	pr_debug("%s: sending %i bytes\n", __func__, packet.hdr.len);
 	dbg_dump_hex((uint8_t*)&packet, packet.hdr.len);
 
-	wrote = hvc_put_chars(hp->vtermno, (char *)&packet, packet.hdr.len);
+	memcpy(buf, &packet, sizeof(packet));
+	wrote = hvc_put_chars(hp->vtermno, buf, packet.hdr.len);
 	if (wrote != packet.hdr.len) {
 		printk(KERN_ERR "hvsi%i: couldn't send query response!\n",
 			hp->index);
-- 
2.25.1


