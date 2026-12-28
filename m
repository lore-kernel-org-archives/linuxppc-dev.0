Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E03E606A682
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 12:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Te5ScgsY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyZgM4KWCz2yfp;
	Mon, 28 Dec 2026 23:01:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::331"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798459279;
	cv=none; b=Ps1IL2xL1+A/JrPHK101BYJdoE09CwEmkEKGEfcb6JdlOWVQPj/n9YV2zvD5YjEoOC41wGIqkor79cdpor8eVbX8gbIAo3KLLbyWSW1Hg9gQgMc4/rC+fsVAPdbGuqN/QZNRcTW4S49+QG97TI7rdIwpRbJxNIjAwawYO3uSDBCJUjZTqcvK0def56jwyUCCyBPaQFFlHqx2vxJfJyOrewI+zyuUmDfvA6CKKR4GnI771HrO6jBDMPt8UbW8zCcGxGmw5Y0nHbBplBNDFBIEX4u1f7x3grCBoRJZmTsNqrdDVpyDpMHElBGSnMGQNQVRB4fEOE21Rt5/LulrQWfq7A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798459279; c=relaxed/relaxed;
	bh=qoGpK6H2zOl1JEljbaxO5knFIADC0uKpiQigDPDjWJY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=YIU6SvcVE389jTcQzbCJSKpg8EetMlRsVkBeypr4xwSWEaVgLZEDlxz9zcPC242rfxbFU4fsaBE0z5340CRCk62QVOjbALKj/YkP+AUeZwmzUXqfH7O7NPoSiQnNq81WhZhkMMFaIlD/0+dv7izHPQLYIAMnCXM31KzRTgiw7wjwN4aJVxBJ23TSfIrS9gJUvGrJbBm3PpgCZMuaIf4uuOk9AyGGNkNl5hLKL2aZV1Rd1dt7t8kmTfXfnKsHeTURmCyO2UVkqD1p4Inop3O0D6NywbtAebhUyfzCcTKy9Qe8/RAhC+xKKnWyrtRhHmg+hquf3bb6f82+BBul5e+tKA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Te5ScgsY; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Te5ScgsY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com [IPv6:2a00:1450:4864:20::331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyZgK2clCz2yDc
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 23:01:16 +1100 (AEDT)
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so38346735e9.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 04:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459273; x=1799064073; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qoGpK6H2zOl1JEljbaxO5knFIADC0uKpiQigDPDjWJY=;
        b=Te5ScgsYch27NT/v/7s1ebweKvZt5zZzE/1DZrl6Gkm9EpxNzOBeAoPwe/XTUfV+XO
         uekTmVesYm62U80vxAcu+q/s/xjjKpPsY+fEw9ZVzIkMU6xqhy+qQSmU2TgOlGfK+Twv
         yeixlWEexlqYE5fjVWinnaikcAvOWQ1vX68sA6fHzrxNUdHLsPA/oLVa3DxlSjEI0jme
         IMNHnlwhaqsctj0XC+Len8MBiiEsrIHaNMbLDql067islE/W/TLEXIednxYAMdKVlM6j
         ynp3FjhuPNtVWKFNlOYGlRXiJFJ3A/jwH5gXNMPCxW7WaZSlVXRq/F3lwv7bL9t5KAB3
         orzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459273; x=1799064073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qoGpK6H2zOl1JEljbaxO5knFIADC0uKpiQigDPDjWJY=;
        b=g4uoaUA1PIK4TiVrEeWB/iSrpg0cdMCoaetjZZ0sKUk9JglJBDlzzgafZBuizuN6O+
         0HdudRuw2kOXt020GvQyTjqDjfxkhmZD4kmFxGRZ6nW9ovbw9f44ESeZbvqiGxRNTpTf
         DnBNfxpFGUFdpRiFBz3ywLlxyqF1loS8PZbfnUPFAJAFZKHbH+AhgQmbewxyJN/sDKaO
         9QgSeuxa29NfAGmdpzt76993YKIcGlwpNUqPhoRUZ9ejRbSVVHeFMlXwKpy5bIaLaC27
         d82rAlqwnNU7arvnXXq9sYQZG4b97zCZZ3wZZxiGyHOJFgkVgMVxUUR6rq4HQ+5BuByG
         otNg==
X-Forwarded-Encrypted: i=1; AL+hErH3tJ6TROs+HVX0ljRaiyJFfIx8JWebJ4+rPOUlpNCV33hIRQ8xGWJeDiWK16lnCnccgJz3sEA/dVM7opg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHfUoW7DDXWsJqz+DEfTMroRUJgeKnS2Q4BjwqGj/8VzrLBSfWx
	CDvegiUHLpPNXeofDhx2Z7WFeCkRnE9yahjH7cmywy+zcnQRY6E+Um/n
X-Gm-Gg: AZFdTZcljqEI5SVL7HXJSMYGdBfb77YmHD2oUK2vZBEKmfOm9OruepRuqAtbIUeUYkx
	q4BfsB+9uwBWhe8KB8Yp5IeKMm8ojP2drtRG6/mC63z1uWngIrccv0fSIK872kR4uUOehc/sbMB
	aBBGsxYv8vDcnmRXh0Ppm0rcBmlM6xCXN8fLYKINsq48pkg8KIUCZZy7w0XhgpVaX+/tT9AvMpn
	m2pOHfvIHVicou0q6aKciDrKdcGTQNAm7kjwijpHVC0EeeefmxzweJj7mf85kD0FjicKnUAUzRS
	oc+wpuVvm1wBNeAx49DiejTvfdkcHuGGrfbZAg0vwDFfEUcwdpEVxEIwc1YgFPZYeGadbLbT3/+
	VnyQ5zvRRmreN80tWrTgCgunrMk6hQgS1fcQI7pfVwLJ5sCuelbv6btOUxIMXpJ/+OOsFNVuukM
	LAzB4zgQcolgm1ceMbffJCr9kzDMECUkyR5ZDuG0fN7+qlBCIFylJ8I5vG9mlJ3P8EMLqSjLi5i
	XKP8xbyHKX0bQvxwGf11VYvdYEjwVXrI+LTkGI3Oa1D6pshOqCiGB6Br1YyC86u1N7XdvYwevcT
	91wgSOdNPWFCC9FEK7ApGE6VvKcrvJMIPcPC4nCs76w2H1d7uUEeepoV6dbXiVGnevePQrAsDaD
	MitxZSxb7GlpwK3m9bfnFEQooQ8VlXOl9+6zDqS6Q0S62teE/EADQJfmqivkCZgD43ml5LDbRKX
	qWr8aZadFZhJGdYCQ12D5A78Q9HZtvA/cyOg6IvX3gPwUjfE0xcAzWbsirqpM7FK8CkGp7JGWdh
	So=
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id 5b1f17b1804b1-4bf341a0169mr65416725e9.28.1798459273461;
        Mon, 28 Dec 2026 04:01:13 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:13 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lukas Stockner <lukas@lukasstockner.de>,
	linuxppc-dev@lists.ozlabs.org,
	bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/4] powerpc32/bpf: Always extend the sign in BPF_MEMSX loads
Date: Mon, 28 Dec 2026 13:01:07 +0100
Message-ID: <20261228120110.57898-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
References: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The JIT sets the upper half of the destination register only when the
verifier does not insert zero extensions. But BPF_MEMSX is a 64-bit load,
so the verifier never inserts anything for it and the upper half keeps
an old value.

Always extend the sign.

Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f5b9441cf46a..8b842642c05d 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1078,8 +1078,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 					EMIT(PPC_RAW_LWZ(dst_reg, src_reg, off));
 					break;
 				}
-				if (!fp->aux->verifier_zext)
-					EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg, 31));
+				EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg, 31));
 
 			} else {
 				switch (size) {
-- 
2.54.0 (Apple Git-157)


