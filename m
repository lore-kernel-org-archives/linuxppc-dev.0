Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC9B606A320
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iL0yIBJs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf6Qs2jYjz3f4Q;
	Wed, 02 Dec 2026 03:53:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796144005;
	cv=none; b=Nd0RWo7sL0gmxCLS+C0DJZqOvHA1s6rqz6zBy1ialPteiM8k/3GXBMaOpGkd4gZi/hrSjqGE3hNm954LOnpsXgpODyEQZyq3sPXKKBg6CP1Fl5nVqeExVuJ5HEXxg/FS2mWSrikTZavxYhBubC28Q5OTi74F7CFa+kFAVYiqhQV33PP6XO9+urKJG1M5NVLRwF8YW0n3WVweq6o+z3E0UJi/NCKzDw0X/ANAvCwTYlgAKnolzYPEPZy9DF1An8sKck7qpRTXVj5t16xUH8nmbk9a+uKHCoLVWWapZplw1oJ7Bc8Goci0qbmnSWacsgZg9jruikQGTAGTLkuBWgwV9g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796144005; c=relaxed/relaxed;
	bh=3osJUFBtoq9Yt9Y05fatlCE//bwFQMcMjLt/F+1NZ6A=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=K7x8kSyxnv6gqWNn1VtDZZ3SSxU0QCwDpvrCBOINcmS3OnGAb19VuN6WwfDl/hl9jIUoEQyJFgsy1thV6XdebX/AQjSYm4ll1CNKLDTgR81kzQuhiI4443LigRD6O1kkkLeXdZUkmOojfSp7M7K9qrc4N/YQQIoIkbUZJCisgR4dh+hzkkPPNdw3xN/UFZxqkZDa7MVy4RMM35rfFUZIXVRS6v2NnWQYtGaUM6VSm2Al9Nk65RRykO2as4yB620gMJdGwA5YnG0SqqD37voW93WPmlQzyAgXhor5YlG157mNQCWpYhJ3C3WCE6sXLHPH4O1D+8ohLi2lRovXrdwuDA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de; dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iL0yIBJs; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org) smtp.mailfrom=lukasstockner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iL0yIBJs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lukasstockner.de (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com [IPv6:2a00:1450:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf6Qq5GXRz3f1d
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:53:23 +1100 (AEDT)
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1939145f8f.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796144000; x=1796748800; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3osJUFBtoq9Yt9Y05fatlCE//bwFQMcMjLt/F+1NZ6A=;
        b=iL0yIBJskSnNwWrhIvUY+O9AhD47OUfRUWTz1Z/MUyUmkyDfApwCGmie5utQXsUME8
         Sv2Mem4HyQJEftdTjvkyG8lcSMDGrlj6Lxsexuwvr/q+NLkrtlLJbQ71iBCiyp1o11hn
         gmzCAcZDwwbsuPE6HtmnJF0xu3O8iEvTpM217jCrZ0wBkqOHfpoUajYun8uf4JXNgFxK
         HICBZToXN049ttC+5Nru5II5EtpHK38LdHOFgZAjnztLC5uMN5e+yHgOyGBOJuh1/9O9
         AH7NW7gj70+QRTgzjgvQpNVJ22IccQxWLaTzRnLdyIlekwGV8sEErVHkucbfsIx4VPIC
         ZGjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144000; x=1796748800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3osJUFBtoq9Yt9Y05fatlCE//bwFQMcMjLt/F+1NZ6A=;
        b=whQefRz2JVTP+0zpd53fVd7n3ru2QGnLhBt2nWiD1Fgr6nmfwkR1PSb7gS9leL/7wt
         CzOfXkYp94i81xZ/SRB+ytctPWgLaXxbxGxwYIG0ty0Xp76q83IpTKfVmeusx4UgVB44
         uFYoxpNYoRInEktwe+MPL/udoYmlv+QpFzO4a6nlfp+GFdfUJx/syGaMv/a6pHG5Ktu2
         Y4fldSjd0Pw3rZjhqV6sIbhZPMWupqNue49lKknaj6QKWapSb/9bLEWVpA+dgyedkj4T
         4k6Piz1O1h8PRTa28Y8KD2jpr8r9AY4yEfg5OUOZtYFu+KHJhB28lGdfxvP7JVqkOcWC
         w0vw==
X-Forwarded-Encrypted: i=1; AL+hErFH9M08RXihO+PQCTawejwYUW508sn/PauyXcjQ+neHTWPB0oqktCXyfllTh+Kg2YcYc54agWlO8o+Au0Q=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+5NBqdaozJIP7Dztxky0zh98fdu0SIwz6zhYz0KjOPk8vsj79e
	xEiV92iw8sz8XUYmyMxAZ5M+FIy7KC5RdP/aJNh4GmfJhQlowg23R2Hv03idFTDmq24=
X-Gm-Gg: AZFdTZek0mxAcp3UWMw/rTcKs5vi3Xb60OmnGtxLlDhjbq+YMJBSsJ0OugxZfT3Mzi0
	WhQKm+AdlS8oCaXzdV1DpjmaZ+krKzba3MV+rlc+gTIh7Z7yTdC84QUl6iro2vIjrzSh5gn1tg8
	Qce7H4hRTXxpdgx3INcovXYM65Df5vOA3BlRWHu0LUqmIxX5mfc91ZrU9ww9yBZpct849/dkspq
	IryAWyCRq4uZ3/TOzR/kLMxdd63EiyCCzgh7jtc/rq4tenytvaW9gqSo6CMr8subfvNYmuyAIUl
	yqWDDWHaaSLLTopGBMfSS5RbDHR8ZAfo58Fjm/xWg1YT3etIn1P/4NJRi4ZjgvgI99fqvfGuFf8
	yMms+LdIBqx2ak+tD+z5+WNxuslca93YjN4AhBGcrSwg58CeM8ShMXsqHyLQxlUjajSvkY/sJry
	7mCPNrGq7wmuKTHebMO9uVKne67csH0Mlwm6IRAgaHjmbSD9WcSpA/p3mb1BHRYL6R8w/yoHvYo
	7P3DucJDqwclWAqiu74KQuedhIaetfQL2O6ZT3rj/uJJBow1jvw3P4AJrXdsk3PxeYVFkl6YNjW
	X+j4/ubnFnY47QTLUNRxmadWoIRPn2ofVQzJoP1GC4HEBpdw1h+Cgvn+Y1PGSvFre8shbmCF0iT
	nAbprMA8+a5/o26dvUn7z
X-Received: by 2002:a5d:5e87:0:b0:4a5:33ad:8724 with SMTP id ffacd0b85a97d-4aba57ea144mr69367864f8f.0.1796143999113;
        Tue, 01 Dec 2026 08:53:19 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:18 -0800 (PST)
From: Lukas Stockner <lukas@lukasstockner.de>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	bpf@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Lukas Stockner <lukas@lukasstockner.de>
Subject: [PATCH v2 5/7] powerpc32/bpf: fix MOV folding with in-place operations
Date: Tue,  1 Dec 2026 17:53:11 +0100
Message-ID: <20261201165313.413960-6-lukas@lukasstockner.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201165313.413960-1-lukas@lukasstockner.de>
References: <20261201165313.413960-1-lukas@lukasstockner.de>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current 3-operand folding combines a MOV to a register with a
subsequent ALU operation to the same register into 3-op instructions,
which use the source of the MOV and the operand of the ALU op as
the two source operands.

However, if the source of the ALU op is the same register that the
previous MOV was supposed to go to, the resulting instruction will
end up using the previous content of the destination register.
For example, "r2 = r1; r2 += r2" gets folded to "r2 = r1 + r2", while
the correct result would be "r2 = r1 + r1".

Therefore, check for this, and use the MOV source for both operands
in that case.

Fixes: 19daf0aef84f ("powerpc/bpf/32: perform three operands ALU operations")
Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
---
 arch/powerpc/net/bpf_jit_comp32.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index c6cc562cf88c..2c3d94c94ed7 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -371,6 +371,10 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		    insn[i - 1].off == 0) {
 			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
 			src2_reg_h = src2_reg - 1;
+			if (BPF_SRC(code) == BPF_X && insn[i].src_reg == insn[i - 1].dst_reg) {
+				src_reg = src2_reg;
+				src_reg_h = src2_reg_h;
+			}
 			ctx->idx = addrs[i - 1] / 4;
 		}
 
-- 
2.56.0


