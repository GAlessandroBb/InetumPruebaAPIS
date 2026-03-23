function fn() {
    var createRandomEmail = function(prefix) {
        return prefix + Math.floor(Math.random() * 10000) + '@gmail.com';
    };

    var buildUser = function(nome, prefix) {
        return {
            nome: nome,
            email: createRandomEmail(prefix),
            password: 'tester',
            administrador: 'true'
        };
    };

    var buildUpdatedUser = function(nome, prefix) {
        return {
            nome: nome,
            email: createRandomEmail(prefix),
            password: 'tester',
            administrador: 'true'
        };
    };

    return {
        buildUser: buildUser,
        buildUpdatedUser: buildUpdatedUser
    };
}